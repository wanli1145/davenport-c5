// Independent coverage check. No reliance on a count, digest, or canonical form.
// Expand listed rows into all eligible bases and search coordinate-sorted words.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_set>
#include <vector>
using namespace std;
using Bits=__uint128_t;
constexpr Bits one(int i){return Bits(1)<<i;}
constexpr Bits all=one(125)-1;
int lo(Bits x) { return uint64_t(x)?__builtin_ctzll(uint64_t(x)):64+__builtin_ctzll(uint64_t(x>>64)); }
int pop(Bits x){return __builtin_popcountll(uint64_t(x))+__builtin_popcountll(uint64_t(x>>64));}
int add[125][125],opp[125], timesg[5][125];
// A single cyclic translation in each of three digits, with no carries.
struct Move{
    Bits wrap[3]; int delta[3];
    Bits operator()(Bits x)const{
        int place=1;
        for(int j=0;j<3;j++,place*=5)
            x=((x&wrap[j])>>(5*place-delta[j])) | ((x&~wrap[j])<<delta[j]);
        return x;
    }
} shiftBy[125];
void initialize(){
    for(int i=0;i<125;i++) for(int j=0;j<125;j++)
        for(int d=1,h=0;d<125;d*=5,h++){
            int v=i/d%5,w=j/d%5;
            add[i][j]+=(v+w)%5*d;
            shiftBy[i].delta[h]=v*d;
            if(v+w>=5)shiftBy[i].wrap[h]|=one(j);
        }
    for(int i=0;i<125;i++){
        for(int k=1;k<5;k++)timesg[k][i]=add[timesg[k-1][i]][i];
        opp[i]=timesg[4][i];
        for(int j=0;j<125;j++)if(shiftBy[i](one(j))!=one(add[i][j]))abort();
    }
}
// dp[h] = negatives of sums of exactly h occurrences. Process one copy at a time.
struct DP{
    Bits s[5]={1,0,0,0,0};
    Bits blocked()const{return s[0]|s[1]|s[2]|s[3]|s[4];}
    void append(int v){
        for(int h=4;h>0;--h)s[h]|=shiftBy[opp[v]](s[h-1]);
    }
};
int N,cap[125],word[33],base[3]={1,5,25};
using Keys=unordered_set<string>;
Keys covered;
long long nodes=0,leaves=0,easy=0,hits=0;
void loadrows(const string&file){
    ifstream in(file); if(!in)abort();
    string line; long long rows=0;
    while(getline(in,line)){
        stringstream s(line);int x,sum=0;vector<int> supp;int m[125]={};
        DP dp; int len=0;
        while(s>>x){
            if(x<=0||x>=125||(dp.blocked()&one(x)))abort();
            dp.append(x);sum=add[sum][x];++len;
            if(++m[x]==1)supp.push_back(x);
        }
        if(!s.eof()||sum!=0||len!=N)abort();
        rows++;
        int a=*max_element(m,m+125);
        for(int u:supp)if(m[u]==a){
            bool lineSet[125]={};
            for(int k=0;k<5;k++)lineSet[timesg[k][u]]=true;
            int b=0;for(int v:supp)if(!lineSet[v])b=max(b,m[v]);
            for(int v:supp)if(!lineSet[v]&&m[v]==b){
                int plane[25];bool inPlane[125]={};
                for(int j=0;j<25;j++){
                    plane[j]=add[timesg[j%5][u]][timesg[j/5][v]];
                    inPlane[plane[j]]=true;
                }
                int c=0;for(int w:supp)if(!inPlane[w])c=max(c,m[w]);
                for(int w:supp)if(!inPlane[w]&&m[w]==c){
                    // Table inversion by evaluating all 125 combinations.
                    int inv[125];
                    for(int j=0;j<125;j++)inv[add[plane[j%25]][timesg[j/25][w]]]=j;
                    string key;key.push_back(a);key.push_back(b);key.push_back(c);
                    for(int x:supp)if(x!=u&&x!=v&&x!=w)key.append(m[x],char(inv[x]));
                    sort(key.begin()+3,key.end());
                    covered.insert(key);
                }
            }
        }
    }
    cerr<<"rows "<<rows<<" expanded "<<covered.size()<<endl;
}
// If the 19-term word has two disjoint six-term zeros, the rest is a seven-term zero.
// Generate each first zero as a sorted submultiset and test the complement by exact-size DP.
int seq[19]; Bits reachable[20][7];
bool partition(int pos,int left,int target,unsigned marked){
    if(!left){
        if(target!=0)return false;
        Bits d[7]={1,0,0,0,0,0,0};
        for(int i=0;i<19;i++)if(!(marked&(1u<<i))){
            for(int k=6;k>=1;k--)d[k]|=shiftBy[seq[i]](d[k-1]);
            if(d[6]&1)return true;
        }
        return false;
    }
    if(!(reachable[pos][left]&one(target)))return false;
    for(int i=pos;i<=19-left;i++){
        if(i>pos&&seq[i]==seq[i-1])continue;
        if(partition(i+1,left-1,add[target][opp[seq[i]]],marked|(1u<<i)))return true;
    }
    return false;
}
bool easy19(const string& key){
    int k=0;
    for(int i=0;i<3;i++)for(int j=0;j<key[i];j++)seq[k++]=base[i];
    for(size_t i=3;i<key.size();i++)seq[k++]=key[i];
    if(k!=19)abort();
    reachable[19][0]=1;
    for(int i=18;i>=0;i--){
        reachable[i][0]=1;
        for(int h=1;h<=6;h++)reachable[i][h]=reachable[i+1][h]|shiftBy[seq[i]](reachable[i+1][h-1]);
    }
    return partition(0,6,0,0);
}
void leaf(int n){
    ++leaves;
    string key(word,word+n);
    if(covered.count(key)){++hits;return;}
    if(N==19 && easy19(key)){++easy;return;}
    cerr<<"UNACCOUNTED ";
    for(unsigned char x:key)cerr<<int(x)<<' ';
    cerr<<endl;exit(1);
}
// Add occurrences in numerical order, independent of multiplicity order in scan.cpp.
void dfs(int n,int left,int target,Bits cand,DP dp,int prev,int copies,int maxCopies){
    ++nodes;
    cand &= ~dp.blocked();
    if(left==1){
        // For length 33 the sum is unrestricted.
        if(N==33){
            if(cand){cerr<<"33 terms without a short zero"<<endl;exit(1);}
            return;
        }
        if(cand&one(target)){word[n]=target;leaf(n+1);}
        return;
    }
    while(cand){
        if(pop(cand)*maxCopies<left)return;
        int v=lo(cand);cand&=cand-1;
        int count=(v==prev?copies:0)+1;
        DP next=dp; next.append(v);
        word[n]=v;
        dfs(n+1,left-1,add[target][opp[v]],cand|(count<cap[v]?one(v):0),next,v,count,maxCopies);
    }
}
long long lowNodes=0; int lowMax=0;
// A word of rank <=2 embeds in the coordinate plane. Test even length 13.
void planar(int n,int start,DP dp){
    ++lowNodes;lowMax=max(lowMax,n);
    if(n==13){cerr<<"13 terms in the plane without a short zero"<<endl;exit(1);}
    for(int x=start;x<25;x++)if(!(one(x)&dp.blocked())){
        DP next=dp; next.append(x); planar(n+1,x,next);
    }
}
int main(int argc,char**argv){
    if(argc<2)return 2;
    initialize();
    for(int k:{19,24,29,33})if(to_string(k)==argv[1])N=k;
    if(N==33){
        planar(0,1,DP{});
        cout<<"plane nodes="<<lowNodes<<" max="<<lowMax<<endl;
    }else{
        if(argc!=3||(N!=19&&N!=24&&N!=29))return 2;
        loadrows(argv[2]);
    }
    for(int a=4;a>=1;a--)for(int b=a;b>=1;b--)for(int c=b;c>=1;c--){
        word[0]=a;word[1]=b;word[2]=c;
        for(int x=1;x<125;x++)cap[x]=x<5?a:x<25?b:c;
        DP dp;int target=0;
        for(int k=0;k<3;k++)for(int j=0;j<word[k];j++){
            dp.append(base[k]);target=add[target][opp[base[k]]];
        }
        long long old=leaves;
        dfs(3,N-a-b-c,target,all&~(one(1)|one(5)|one(25)),dp,0,0,a);
        cerr<<a<<b<<c<<" : "<<leaves-old<<" words"<<endl;
    }
    cout<<"n="<<N<<" nodes="<<nodes<<" leaves="<<leaves<<" covered="<<hits<<" easy="<<easy<<endl;
    return (hits==int64_t(covered.size())&&leaves==hits+easy)?0:1;
}
