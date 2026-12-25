''
  #Eventually move this to a real system so programs controls all initExtra related to them
  atuin-bind '\e[6~' atuin-search

  __atuin_big() {
      local -x ATUIN_INLINE_HEIGHT=40
      __atuin_history
      }
  atuin-bind '\e[5~' __atuin_big
''
