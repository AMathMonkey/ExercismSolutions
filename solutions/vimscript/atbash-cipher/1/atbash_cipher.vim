vim9script

def EncodeOne(char: string): string
  if char =~# '[0-9]' | return char | endif
  return nr2char(char2nr('z') - char2nr(char) + char2nr('a'))
enddef

def g:AtbashEncode(plaintext: string): string
  var without_spaces = [plaintext->tolower()]
    ->matchstrlist('[a-z0-9]')
    ->mapnew((_idx, d) => EncodeOne(d.text))
    ->join('')
  var groups = [without_spaces]->matchstrlist('\S\{1,5}')
  return groups->mapnew((idx, d) => d.text .. (idx != (groups->len() - 1) ? ' ' : ''))->join('')
enddef

def g:AtbashDecode(cipher: string): string
  return [cipher]->matchstrlist('[a-z0-9]')->mapnew((_idx, d) => EncodeOne(d.text))->join('')
enddef
