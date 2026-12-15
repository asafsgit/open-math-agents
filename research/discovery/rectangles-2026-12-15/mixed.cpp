// Use the original cost tables and Aigner prefix checker.
#include <bits/stdc++.h>
using namespace std;
using I=long long;
using P=pair<int,int>;
struct T {I vol=0,sc=0,h=0,c=0,f=0;};
T operator+(T a,T b){return {a.vol+b.vol,a.sc+b.sc,a.h+b.h,a.c+b.c,a.f+b.f};}
T operator-(T a,T b){return {a.vol-b.vol,a.sc-b.sc,a.h-b.h,a.c-b.c,a.f-b.f};}
T mn(T a,T b){return {min(a.vol,b.vol),min(a.sc,b.sc),min(a.h,b.h),min(a.c,b.c),min(a.f,b.f)};}
bool neg(T x){return min({x.vol,x.sc,x.h,x.c,x.f})<0;}
T pure[130][130],mixd[130][130],A,B;
int bound[64];
struct Step {T x,y,z;int i,j;};
struct Block {int a,b; vector<Step> cuts;T u,v;I rest=0;};
vector<Block> blocks;
int ii[8],jj[8],n;
bool star(){
 int s[128]={},l[128]={},r[128]={};
 for(int t=0;t<n;t++){
  int a=blocks[t].a,b=blocks[t].b,i=ii[t],j=jj[t];
  l[max(i,j)]+=min(i,j);r[max(a-i,b-j)]+=min(a-i,b-j);
  s[max(i,b-j)]+=min(i,b-j);s[max(a-i,j)]+=min(a-i,j);
 }
 for(int *p:{s,l,r}){
  int k=0,total=0;
  for(int q=64;q>0 && k<64;q--)for(int j=0;j<p[q] && k<64;j++){
    total+=q;if(total>bound[k++])return false;
  }
 }
 return true;
}

I visits,cap;
struct Limit {};
#include "sixth.hpp"
bool deep;
bool solve(int t,T x,T y,T z){
 if(t==n)return star() && (!deep || sixth::all());
 auto &b=blocks[t];
 for(auto &e:b.cuts){
   if(++visits>cap)throw Limit{};
   if(e.x.h+e.y.h+e.z.h+b.rest>x.h+y.h+z.h)break;
   T a=x-e.x,d=y-e.y,c=z-e.z;
   if(neg(a-b.u)||neg(d-b.u)||neg(c-b.v))continue;
   ii[t]=e.i;jj[t]=e.j;
   if(solve(t+1,a,d,c))return true;
 }
 return false;
}
int main(int argc,char**argv){cap=argc>1?stoll(argv[1]):20000000;
 deep=argc>2; if(deep)sixth::read();
 int m;cin>>m;
 for(int t=0;t<m;t++){
  int a,b;I h,g,c,f;cin>>a>>b>>h>>g>>c>>f;
  T x{a*b,2*a*b-a-b,h,c,f};
  pure[a][b]=pure[b][a]=x;x.h=g;mixd[a][b]=mixd[b][a]=x;
 }
 I h,g,f;cin>>h>>g>>f; A={729,1298,h,1298,f};B={729,1298,g,1298,f};
 for(int &x:bound)cin>>x;
 int total=0,old=0,now=0,last=0;
 int p[8];
 while(cin>>p[0]){
  for(int i=1;i<8;i++)cin>>p[i];
  cin>>n;blocks.clear();
  for(int t=0;t<n;t++){
    int a,b;cin>>a>>b;Block e{a,b,{},A,B};
    for(int i=0;i<=a;i++)for(int j=0;j<=b;j++){
      T x=pure[i][j],y=pure[a-i][b-j],z=mixd[a-i][j]+mixd[i][b-j];
      if(x.vol+y.vol+z.vol!=a*b||z.vol>729)continue;
      e.cuts.push_back({x,y,z,i,j});
    }
    blocks.push_back(e);
  }
  stable_sort(blocks.begin(),blocks.end(),[](auto &a,auto &b){return a.a*a.b>b.a*b.b;});
  T u{},v{};I rest=0;
  for(int t=n-1;t>=0;t--){
    auto &b=blocks[t];b.u=u;b.v=v;b.rest=rest;
    auto key=[](const Step &e){return e.x.h+e.y.h+e.z.h;};
    stable_sort(b.cuts.begin(),b.cuts.end(),[&](auto &a,auto &b){return key(a)<key(b);});
    assert(!b.cuts.empty());rest+=key(b.cuts.front());
    T q=A,r=B;
    for(auto &e:b.cuts){q=mn(q,e.x);r=mn(r,e.z);}
    u=u+q;v=v+r;
  }
  total++;
  visits=0;for(auto &m:sixth::memo)m.clear();
  cout<<total<<" ";
  try{
    if(solve(0,A,A,B)){
      cout<<"pass "<<visits;
      for(int t=0;t<n;t++)cout<<" "<<ii[t]<<" "<<jj[t];
      if(deep)for(auto &row:sixth::answer){
        cout<<" |";for(auto [i,j]:row)cout<<" "<<i<<" "<<j;
      }
    }else cout<<"excluded "<<visits;
  }catch(Limit&){cout<<"unknown "<<visits;}
  cout<<endl;
 }
 assert(total==91);
}
