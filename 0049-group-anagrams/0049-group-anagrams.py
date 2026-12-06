class Solution:
    def groupAnagrams(self, strs: list[str]) -> list[list[str]]:
        a=[]
        for i in range(len(strs)):
            a.append(''.join(sorted(strs[i])))
        s=set(a)
        d=list(s)
        b=[]
        for i in range(len(d)):
            c=[]
            for j in range(len(a)):
                if d[i]==a[j]:
                    c.append(strs[j])
            b.append(c)
        return b