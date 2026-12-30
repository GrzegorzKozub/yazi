local M = {}

M.setup = function()
  function Entity:found()
    if not self._file.is_hovered then
      return ''
    end
    local idx, count = self._file:found()
    if not idx or idx >= 99 then
      return ''
    end
    local s = string.format('%d󰿟%s', idx + 1, count >= 100 and '99+' or count) -- 󰿟 nf-md-slash_forward
    return ui.Line { '  ', ui.Span(s):style(th.mgr.find_position) }
  end
end

return M
