// Independent choices for test six on each of the three responses to test five.
// Input fields in T are volume, score, history, 8.json, 4.json.
namespace sixth {
T price[4][65][65],budget[4];
int lim[32];
using Shape=vector<P>;
using Moves=vector<P>;
map<Shape,Moves> memo[2];
Moves answer[3];
void read(){
 int m;cin>>m;
 for(int j=0;j<=m;j++){
   int a=0,b=0;
   if(j<m)cin>>a>>b;
   I h[4],r[2],s[2];
   for(auto &x:h)cin>>x;
   for(auto &x:r)cin>>x;
   for(auto &x:s)cin>>x;
   for(int k=0;k<4;k++){
     if(j==m)budget[k]={243,406,h[k],s[k%2],r[k%2]};
     else price[k][a][b]=price[k][b][a]={a*b,2*a*b-a-b,h[k],s[k%2],r[k%2]};
   }
 }
 for(auto &x:lim)cin>>x;
}
void append(Shape &q,int a,int b){if(a*b)q.emplace_back(max(a,b),min(a,b));}
map<P,vector<Step>> table[2];
const vector<Step>& options(int k,P p){
 auto &tab=table[k];
 if(tab.count(p))return tab.at(p);
 auto &out=tab[p];
 auto [a,b]=p;
 for(int i=0;i<=a;i++)for(int j=0;j<=b;j++){
   auto &u=price[2*k],&v=price[2*k+1];
   T x=u[i][j],y=u[a-i][b-j],z=v[i][b-j]+v[a-i][j];
   if(x.vol+y.vol+z.vol==a*b && z.vol<=243)out.push_back({x,y,z,i,j});
 }
 stable_sort(out.begin(),out.end(),[](auto &l,auto &r){
   return l.x.h+l.y.h+l.z.h<r.x.h+r.y.h+r.z.h;
 });
 return out;
}
bool stars(const Shape &q,const Moves &w){
 int freq[3][33]={};
 for(size_t t=0;t<q.size();t++){
   auto [a,b]=q[t];auto [i,j]=w[t];
   auto put=[&](int k,int u,int v){if(u*v)freq[k][max(u,v)]+=min(u,v);};
   put(0,i,j);put(1,a-i,b-j);put(2,i,b-j);put(2,a-i,j);
 }
 for(auto &v:freq){
   int s=0,t=0;
   for(int i=32;i>0;i--)for(int j=0;j<v[i] && t<32;j++){
     s+=i;if(s>lim[t++])return false;
   }
 }
 return true;
}
bool feasible(Shape &q,int kind){
 if(q.empty()){answer[kind].clear();return true;}
 int k=(kind==2);
 sort(q.begin(),q.end(),[](P a,P b){return make_tuple(a.first*a.second,a)>make_tuple(b.first*b.second,b);});
 auto &cache=memo[k];
 if(cache.count(q)){answer[kind]=cache.at(q);return !answer[kind].empty();}
 int m=q.size();
 vector<const vector<Step>*> opts(m);
 vector<I> low(m+1);
 vector<T> u(m+1),v(m+1);
 T base=budget[2*k],mixed=budget[2*k+1];
 for(int t=m-1;t>=0;t--){
    auto &c=options(k,q[t]);if(c.empty())return false;
    opts[t]=&c;
    I cost=c.front().x.h+c.front().y.h+c.front().z.h;
    low[t]=low[t+1]+cost;
    T a=base,b=mixed;
    for(auto &e:c){a=mn(a,e.x);b=mn(b,e.z);}
    u[t]=a+u[t+1];v[t]=b+v[t+1];
 }
 Moves moves(m);
 auto search=[&](auto &&self,int t,T x,T y,T z)->bool{
   if(t==m)return stars(q,moves);
   for(auto &e:*opts[t]){
     if(++visits>cap)throw Limit{};
     if(e.x.h+e.y.h+e.z.h+low[t+1]>x.h+y.h+z.h)break;
     T a=x-e.x,b=y-e.y,c=z-e.z;
     if(neg(a-u[t+1])||neg(b-u[t+1])||neg(c-v[t+1]))continue;
     moves[t]={e.i,e.j};
     if(self(self,t+1,a,b,c))return true;
   }
   return false;
 };
 bool ok=search(search,0,base,base,mixed);
 if(!ok)moves.clear();
 answer[kind]=moves;
 if(cache.size()<100000)cache[q]=moves;
 return ok;
}
bool all(){
 Shape q[3];
 for(int t=0;t<n;t++){
   int a=blocks[t].a,b=blocks[t].b,i=ii[t],j=jj[t];
   append(q[0],i,j);append(q[1],a-i,b-j);
   append(q[2],i,b-j);append(q[2],a-i,j);
 }
 return feasible(q[0],0)&&feasible(q[1],1)&&feasible(q[2],2);
}
}
