# Disable file completion
complete -c music-tags -f

# Global options
complete -c music-tags -s h -l help -d 'Show help'
complete -c music-tags -s r -l remove-tags -d 'Remove all MP3 music tags of a chosen directory'
complete -c music-tags -s i -l remove-images -d 'Remove all MP3 music image tags of a chosen directory'
complete -c music-tags -s s -l show -d 'Show all MP3 music tags of a chosen directory'
