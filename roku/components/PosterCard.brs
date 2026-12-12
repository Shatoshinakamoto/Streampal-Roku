sub showItem()
    item = m.top.itemContent
    if item = invalid then return
    m.top.findNode("title").text = item.title
    m.top.findNode("art").uri = item.hdPosterUrl
end sub
sub showFocus()
    color = "#292132"
    if m.top.focusPercent > 0.5 then color = "#7c3aed"
    m.top.findNode("border").color = color
end sub
