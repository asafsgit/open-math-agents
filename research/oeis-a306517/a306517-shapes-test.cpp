#include <bitset>
#include <cstdint>
#include <iostream>
#include <map>
#include <tuple>
using U=uint64_t;
int len(U n){return 64-__builtin_clzll(n);}
U rev(U n){U r=0; while(n){r=2*r+n%2;n/=2;}return r;}
U f(U n){return n+rev(n);}
U w(U n){return 2*n+3*(U(1)<<(len(n)-1));}
int main(){
 std::map<std::tuple<int,int,int,int,int,int,int,int>,int> profile;
 unsigned count=0,direct_fail=0,commute_fail=0,shape_fail=0;
 for(int l=4;l<=25;l++){
  U hi=U(1)<<(l-1), end=hi+(hi>>1);
  for(U n=hi;n<end&&n<=20000000;n+=4){
   U a=f(n),b=f(a),c=f(b),d=f(c);
   if(d!=w(n))continue;
   if(n==rev(n)||a==rev(a)||b==rev(b)||c==rev(c))shape_fail++;
   count++;
   if(a%4!=1||c%4!=1||len(a)!=l||len(b)!=l+1||len(c)!=l+1||
      a>>(l-2)!=3||b>>(l-1)!=2||c>>(l-1)!=3||b%4!=0)shape_fail++;
   auto p=std::make_tuple(len(a)-l,len(b)-l,len(c)-l,a>>(len(a)-2),b>>(len(b)-2),c>>(len(c)-2),b%4,b%8);
   profile[p]++;
   if(f(f(d))!=w(b))commute_fail++;
   if(f(f(f(f(d))))!=w(d))direct_fail++;
  }
 }
 std::cout<<count<<" starts "<<commute_fail<<" commute failures "<<direct_fail<<" growth failures "<<shape_fail<<" shape failures\n";
 for(auto [p,num]:profile){auto [a,b,c,x,y,z,s,t]=p;std::cout<<a<<' '<<b<<' '<<c<<" prefixes "<<x<<' '<<y<<' '<<z<<" second mod4/mod8 "<<s<<' '<<t<<": "<<num<<'\n';}
}
