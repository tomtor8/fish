# Fish Scripts

My personal collection of Fish scripts.

## OCR screenshot in clipboard

- create `ocr-lang.txt` in `ocr_scripts` that contains one line with the Tesseract language code
- language codes can be ONE of: eng|spa|rus|hun|slk
- put the file in the .gitignore file

```
ocr_scripts/ocr-lang.txt
```

### Fish OCR functions

**Before performing OCR on screenshots**

- check the current OCR language with the following command: `get-ocr-lang`
- set the OCR language with the command: `set-ocr-lang`
- the functions are in my dotfiles repository
