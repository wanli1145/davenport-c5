// Exact certificates for completed zero-sum sequences in C5^3.
// Read 19/24/29 group elements per line in base-5 encoding.
// Emit t-1 disjoint blocks followed by 2r+1 blocks covering the rest r times.
// Masks index the original input positions, starting with bit 0. Failure = "-".
#include <algorithm>
#include <cctype>
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Counts=__uint128_t; // 5 bits per distinct element, low 4 data bits
struct Block {Counts k; int size;};
constexpr Counts high=[](){Counts x=0;for (int i=0;i<25;++i)x=x*32+16;return x;}();
bool fits(Counts a,Counts b){return (((b|high)-a)&high)==high;}
int add[125][125],neg[125];
struct Solver{
    int n=0,d=0,t=0;
    int v[25]{},m[25]{},pos[25][4]{};
    Counts all=0;
    vector<Block> left[125], blocks;
    Counts rem[2]{},cover[7]{};
    int h=0;
    void parse(const string &line){
        const char *s=line.c_str();
        while (true){
            char *end=nullptr;
            long x=strtol(s,&end,10);
            if(s==end){
                while(*s && isspace(static_cast<unsigned char>(*s))) ++s;
                if(*s)throw runtime_error("expected integer");
                break;
            }
            if(x<=0||x>=125) throw runtime_error("invalid vector");
            int i=0;
            while(i<d&&v[i]!=x) ++i;
            if(i==d){
                if(d==25)throw runtime_error("too many distinct elements");
                v[d++]=x;
            }
            if(m[i]>=4||n>=29) throw runtime_error("input length or multiplicity");
            pos[i][m[i]++]=n++;
            all+=Counts(1)<<(5*i);
            s=end;
        }
        int g=0;
        for(int i=0;i<d;++i)for(int j=0;j<m[i];++j)g=add[g][v[i]];
        if(g || (n!=19&&n!=24&&n!=29)) throw runtime_error("expected zero-sum S of length 19/24/29");
        t=(n-14)/5;
    }
    template<bool L> void half(int i,int end,int g,Counts k,int count){
        if(i==end){
            if constexpr(L) left[g].push_back({k,count});
            else for(auto b:left[neg[g]]){
                // Keep half or less. Longer blocks at the last cover step
                // will be recovered by subtraction.
                int size=b.size+count;
                if(size && size*2<=n) blocks.push_back({k+b.k,size});
            }
            return;
        }
        for(int j=0;j<=m[i];++j){
            half<L>(i+1,end,g,k+(Counts(j)<<(5*i)),count+j);
            g=add[g][v[i]];
        }
    }
    bool search(const vector<Block> &B,int i,int hleft,Counts mleft,Counts goal,int len){
        for (;i<int(B.size());++i){
            auto b=B[i];
            if(b.size*hleft>len) break;
            if(!fits(b.k,goal)) continue;
            auto rest=goal-b.k;
            cover[hleft-1]=b.k;
            if(hleft==2){
                if(fits(rest,mleft)){cover[0]=rest; return true;}
            }else if(search(B,i,hleft-1,mleft,rest,len-b.size)) return true;
        }
        return false;
    }
    bool solve(int steps,int start,Counts rest,int size){
        if(steps){
            for(int i=start;i<int(blocks.size());++i){
                auto b=blocks[i];
                if(size-b.size < (steps+1)*blocks[0].size) break;
                if(!fits(b.k,rest)) continue;
                rem[steps-1]=b.k;
                if(solve(steps-1,i,rest-b.k,size-b.size)) return true;
            }
            return false;
        }
        vector<Block> B;
        B.reserve(blocks.size());
        for(auto b:blocks){
            if(2*b.size>size) break;
            if(fits(b.k,rest)) B.push_back(b);
        }
        if(B.empty()) return false;
        for(int r=1;r<=(t==1?3:2);++r){
            h=2*r+1;
            if(search(B,0,h,rest,r*rest,r*size)) return true;
        }
        return false;
    }
    uint32_t mask(Counts k,int *offset,int *capacity){
        uint32_t mask=0;
        for(int i=0;i<d;++i,k>>=5){
            int a=k&31;
            for(int j=0;j<a;++j){
                mask|=uint32_t(1)<<pos[i][offset[i]++];
                if(offset[i]==capacity[i])offset[i]=0;
            }
        }
        return mask;
    }
    void print(){
        int offset[25]{};
        for(int j=0;j<t-1;++j){
            uint32_t bits=0;
            for(int i=0;i<d;++i){
                int a=(rem[j]>>(5*i))&31;
                while(a--)bits|=uint32_t(1)<<pos[i][--m[i]];
            }
            printf("%u ",bits);
        }
        for(int j=0;j<h;++j)printf("%u%c",mask(cover[j],offset,m),j==h-1?'\n':' ');
    }
    int run(const string& line){
        parse(line);
        int s=0,i=0;
        while(s*2<n)s+=m[i++];
        half<true>(0,i,0,0,0);
        half<false>(i,d,0,0,0);
        sort(blocks.begin(),blocks.end(),[](Block a,Block b){return a.size!=b.size?a.size<b.size:a.k<b.k;});
        if(!solve(t-1,0,all,n)){puts("-");return 0;}
        print();
        return h;
    }
};
int main(){
    for(int i=0;i<125;++i)for(int j=0;j<125;++j){
        add[i][j]=(i%5+j%5)%5+5*((i/5%5+j/5%5)%5)+25*((i/25+j/25)%5);
        if(!add[i][j]) neg[i]=j;
    }
    int stats[8]{};
    string line;
    while(getline(cin,line))++stats[Solver().run(line)];
    fprintf(stderr,"triple=%d quintuple=%d septuple=%d unresolved=%d\n",stats[3],stats[5],stats[7],stats[0]);
    return stats[0]?1:0;
}
