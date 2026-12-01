{ counter[$1]++}
END { 
    print "number: frequency"; 
    for (key in counter)  
        if (counter[key] > max) max = counter[key] 
    answer = 1
    for (key in counter)
        if (counter[key] >= max - 1) answer *= key 
    print answer
}
