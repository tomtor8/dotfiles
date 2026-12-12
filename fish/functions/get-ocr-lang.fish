function get-ocr-lang --description "Get the name of current Tesseract language"
    set -l lang_file ~/Projects/fish/ocr_scripts/ocr-lang.txt
    test -e $lang_file
    or begin
        echo "File ocr-lang.txt does not exist! Could not get the OCR language!"
        return 1
    end

    set -l current_lang
    # read first line of ocr-lang.txt
    if read -f line <$lang_file
        set current_lang (string trim -- "$line")
    else
        set current_lang error
    end

    if contains "$current_lang" eng slk spa rus hun
        echo "Current OCR language is: $current_lang"
        return 0
    end

    # test if empty string
    if test -z "$current_lang"
        echo "File ocr-lang.txt is empty! Coul not get the OCR language!"
        return 1
    end

    echo "Language value in ocr-lang.txt is incorrect (must be eng|slk|spa|hun|rus)!"
    return 1
end
