function set-ocr-lang --description "Set Tesseract OCR language"
    set -l lang_file ~/Projects/fish/ocr_scripts/ocr-lang.txt
    test -e $lang_file
    or begin
        echo "ocr-lang.txt in ocr_scripts does not exist. Cannot set the OCR language."
        return 1
    end

    set -l current_lang
    # read first line of ocr-lang.txt
    if read -f line <$lang_file
        set current_lang (string trim -- "$line")
    else
        set current_lang empty
    end

    test -z "$current_lang"
    and set current_lang "not yet set"

    set -l lang (gum choose "eng" "slk" "spa" "hun" "rus")
    set lang (string trim -- $lang)

    if contains -- "$lang" eng hun slk hun spa
        echo $lang >$lang_file
        echo "Tesseract OCR language updated to: $lang"
        return 0
    else
        echo "Nothing changed, current OCR language is: $current_lang"
        return 1
    end
end
