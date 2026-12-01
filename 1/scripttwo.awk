{ counter[$1]++}
END { 
    min = 999999
    for (key in counter)  
        if (counter[key] < min) min = counter[key] 
    answer = 1
    for (key in counter)
        if (counter[key] <= min + 1) answer *= key 
    print "the answer is"
    print answer
}
