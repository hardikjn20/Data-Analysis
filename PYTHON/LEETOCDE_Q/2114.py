
#! MAX NO OF WORDS FOUND IN A SENTENCE

def max_Word(sentences:list[str]):
    return max(s.count(" ")+1 for s in sentences)