// Search only: every returned solution checked by independent verifier.
#include <array>
#include <cstdio>
#include <iostream>
#include <fstream>
#include <sstream>
#include <cstdint>
#include <algorithm>
#include <ctime>
using namespace std;
using Mask=__uint128_t;
constexpr Mask ALL=(Mask(1)<<125)-1;
Mask tag[125][5];
int value[125][125];
int pop(Mask v) {return __builtin_popcountll((uint64_t)v)+__builtin_popcountll((uint64_t)(v>>64));}
int first(Mask v) {return uint64_t(v)?__builtin_ctzll(uint64_t(v)):64+__builtin_ctzll(uint64_t(v>>64));}
uint64_t seed=123456789;
unsigned choose(unsigned n){
 seed^=seed<<13; seed^=seed>>7; seed^=seed<<17;
 return (unsigned)((uint32_t)seed*uint64_t(n)>>32);
}
struct Layers{
 Mask b[5]={};
 void add(Mask s){
  for(int i=0;i<5 && s;i++){
   Mask out=b[i]&s;b[i]^=s;s=out;
  }
 }
 void remove(Mask s){
  for(int i=0;i<5 && s;i++){
   b[i]^=s;s&=b[i];
  }
 }
 Mask low(int k) const {
   Mask small=ALL&~(b[2]|b[3]|b[4]);
   switch(k){
    case 2:return small&~b[1];
    case 3:return small&~(b[1]&b[0]);
    case 4:return small;
    case 5:return small|(b[2]&~(b[0]|b[1]|b[3]|b[4]));
    default:abort();
   }
 }
};
int solve(const int v[],int a[], int n,int K,int tries,bool allowBalanced){
 for(int tr=0;tr<tries;tr++){
  Layers L;
  for(int i=0;i<n;){
    int j=i; while(j<n&&v[j]==v[i])j++;
    int order[]={0,1,2,3,4};
    if(j>i+5)abort();
    for(int t=i;t<j;t++){
     swap(order[t-i],order[t-i+choose(5-(t-i))]);
     a[t]=order[t-i];L.add(tag[v[t]][a[t]]);
    }
    i=j;
  }
  int ban[3]={-1,-1,-1};
  for(int step=0;step<64;step++){
   auto bad=L.low(K);
   if(!bad) {
    int sum=0;
    for(int j=0;j<n;j++)sum+=a[j];
    if(sum%5) return 64*tr+step+1;
    break;
   }
   // A missing final layer can cancel if the two nonzero sign classes tie.
   if(allowBalanced && pop(bad)==1){
    int f=first(bad),zero=0,unit=0,sum=0;
    for(int i=0;i<n;i++){
      int r=(value[v[i]][f]-a[i]+5)%5;
      zero+=r==0;
      unit+=(r==1 || r==4);
      sum+=a[i];
    }
    if(zero==K-1 && 2*unit==n-zero && sum%5) return 64*tr+step+1;
   }
   auto weak=L.low(K+1);
   int omit=choose(pop(bad));auto sub=bad;
   for(;omit>0;--omit)sub&=sub-1;
   int f=first(sub);
   int best=-100,j=-1;
   bool random=choose(12)==0;
   for(int i=0;i<n;i++) if(i!=ban[0]&&i!=ban[1]&&i!=ban[2]){
     int q=v[i], b=value[q][f];if(a[i]==b)continue;
     int gain=pop(tag[q][b]&bad), loss=pop(tag[q][a[i]]&weak);
     int y=(random?0:(gain-loss)*10)+int(choose(10));
     if(y>best){best=y;j=i;}
   }
   if(j<0)break;
   ban[step%3]=j;
   L.remove(tag[v[j]][a[j]]);
   a[j]=value[v[j]][f];L.add(tag[v[j]][a[j]]);
  }
 }
 return -1;
}
int main(int argc,char **argv){
 for(int x=0;x<125;x++)for(int f=0;f<125;f++){
  int r=((x%5)*(f%5)+(x/5%5)*(f/5%5)+(x/25)*(f/25))%5;
  value[x][f]=r;tag[x][r]|=Mask(1)<<f;
 }
 string line; int count=0,fail=0,worst=0;long long total=0;
 int tries=argc>=2?atoi(argv[1]):100;
 while(getline(cin,line)){
   istringstream input(line);
   int n=0,v[40],a[40];
   for(int x;input>>x;){
     if(n>=29||x<1||x>124)abort();
     v[n++]=x;
   }
   if(n!=19&&n!=24&&n!=29)abort();
   int K=(n-9)/5;
   int s=solve(v,a,n,K,tries,false);
   if(s<0)s=solve(v,a,n,K,3000,true);
   if(s<0){fail++;cout<<"-\n";}
   else{
    total+=s;
    worst=max(worst,s);
    for(int i=0;i<n;i++)cout<<a[i];cout<<'\n';
   }
   count++;
 }
 cerr<<"total "<<count<<" fail "<<fail<<" avg "<<total/double(count-fail)<<" worst "<<worst<<" time "<<clock()/double(CLOCKS_PER_SEC)<<"\n";
 return fail?1:0;
}
