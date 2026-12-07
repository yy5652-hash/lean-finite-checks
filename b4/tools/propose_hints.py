"""Generate untrusted preorder hints from the paper's C++ baseline, with a depth cut.
Usage: python3 propose_hints.py DEPTH DIRECTORY [SOURCE] [LOWER_RECIPROCAL] [UPPER_RECIPROCAL]
The Lean checker independently validates successful leaves. Each token consists of four
hexadecimal digits. No numeric bound is imported.
"""
import pathlib
import subprocess
import sys
import tempfile

depth = int(sys.argv[1])
out = pathlib.Path(sys.argv[2]).resolve()
out.mkdir(exist_ok=True)
source = pathlib.Path(sys.argv[3])  # check_gap.cpp from the Zenodo supplement (10.5281/zenodo.24866277)
src = source.read_text()
src = src.replace('#include <vector>', '#include <vector>\n#include <cstdio>\nFILE* hints; int winner;')
src = src.replace('    if(slice(s,m,true', '    winner=-1;\n    if(slice(s,m,true')
src = src.replace('if(good)return true;', 'if(good){winner=int(&c-choices.data());return true;}')
start = src.index('bool visit(Box b,int depth)')
end = src.index('int main(', start)
src = src[:start] + r"""
int max_depth, tile;
void token(int code){std::fprintf(hints,"%04x",code);}
void visit(Box b, int depth){
    ++cells;
    Spectrum s;
    if(!prepare(b,s)){++empty;token(1);return;}
    if(close_box(s)){++leaves;token(winner<0?1:3+winner);return;}
    if(depth>=max_depth){token(2);return;}
    token(0);
    int j=0; const int weights[]={3,2,3,2};
    for(int i=1;i<4;++i)if((b[i].hi-b[i].lo)*weights[i]>(b[j].hi-b[j].lo)*weights[j])j=i;
    I64 mid=(b[j].lo+b[j].hi)/2;
    // Match Lean's Euclidean midpoint, also for negative odd endpoints.
    if(b[j].lo+b[j].hi<0 && (b[j].lo+b[j].hi)%2) --mid;
    Box right=b; b[j].hi=mid; right[j].lo=mid;
    visit(b,depth+1);visit(right,depth+1);
}
void tiles(Box b, int depth, int id) {
    if(depth==3) {
        char path[40]; std::snprintf(path,sizeof(path),"tile%d.hex",id);
        hints=std::fopen(path,"w"); if(!hints)std::exit(4);
        visit(b,depth);std::fclose(hints);
        std::cerr<<"tile="<<id<<" cumulative cells="<<cells<<" closed="<<leaves<<" empty="<<empty<<"\n";
        return;
    }
    int j=0; const int weights[]={3,2,3,2};
    for(int i=1;i<4;++i)if((b[i].hi-b[i].lo)*weights[i]>(b[j].hi-b[j].lo)*weights[j])j=i;
    I64 mid=(b[j].lo+b[j].hi)/2;
    Box right=b; b[j].hi=mid; right[j].lo=mid;
    tiles(b,depth+1,2*id);tiles(right,depth+1,2*id+1);
}
""" + src[end:]
src = src[:src.index('    bool ok=visit')] + """
    max_depth=std::atoi(std::getenv("HINT_DEPTH"));
    tiles({interval(0,1),interval(-1,1),interval(0,1),tau},0,0);
}
"""
import os
with tempfile.TemporaryDirectory(dir=out) as tmp:
    cpp = pathlib.Path(tmp) / "generate.cpp"
    exe = pathlib.Path(tmp) / "generate"
    cpp.write_text(src)
    subprocess.run(["clang++", "-O3", "-std=c++17", str(cpp), "-o", str(exe)], check=True)
    subprocess.run(["nice", "-n", "15", str(exe), "3", "8",
                    sys.argv[4] if len(sys.argv)>4 else "0",
                    sys.argv[5] if len(sys.argv)>5 else "3"], check=True,
                   cwd=out, env=dict(os.environ, HINT_DEPTH=str(depth)))
