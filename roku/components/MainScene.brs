sub init()
    m.top.backgroundColor = "#0a0a0a"
    m.rows = m.top.findNode("rows")
    m.player = m.top.findNode("player")
    m.actions = m.top.findNode("actions")
    m.actions.buttons = ["Play", "Add / remove My List", "Back"]
    m.actions.observeField("buttonSelected", "actionSelected")
    m.rows.observeField("rowItemSelected", "itemSelected")
    m.rows.observeField("rowItemFocused", "itemFocused")
    m.player.observeField("state", "playerState")
    m.registry = CreateObject("roRegistrySection", "StreamPal")
    m.saved = ParseJson(m.registry.Read("myList"))
    if m.saved = invalid then m.saved = {}
    m.detail = false
    m.entries = ParseJson(ReadAsciiFile("pkg:/catalog.json"))
    buildRows()
    m.rows.setFocus(true)
    ' Optional remote feed: change this URL only to your trusted HTTPS endpoint.
    feedUrl = ""
    if feedUrl <> ""
        m.task = CreateObject("roSGNode", "CatalogTask")
        m.task.url = feedUrl
        m.task.observeField("result", "catalogLoaded")
        m.task.control = "RUN"
    end if
end sub

sub catalogLoaded()
    data = m.task.result
    if data <> invalid and data.count() > 0
        m.entries = data
        buildRows()
    else
        m.top.findNode("status").text = "Catalog unavailable. Showing bundled development sample."
    end if
end sub

sub buildRows()
    root = CreateObject("roSGNode", "ContentNode")
    names = ["Featured", "Movies", "TV Shows", "My List"]
    for each name in names
        row = root.createChild("ContentNode")
        row.title = name
        for each entry in m.entries
            include = name = "Featured"
            if name = "Movies" and entry.kind = "movie" then include = true
            if name = "TV Shows" and entry.kind = "episode" then include = true
            if name = "My List" and m.saved.DoesExist(entry.id) then include = true
            if include
                node = row.createChild("ContentNode")
                node.id = entry.id
                node.title = entry.title
                node.description = entry.description
                node.hdPosterUrl = entry.poster
                node.url = entry.url
                node.streamFormat = entry.streamFormat
            end if
        end for
        if row.getChildCount() = 0 then root.removeChild(row)
    end for
    m.rows.content = root
    m.top.findNode("status").text = "OK: details    *: My List    Back: return    |    Development catalog"
    if root.getChildCount() > 0
        showSummary(root.getChild(0).getChild(0))
    end if
end sub

function focusedItem(index as Object) as Dynamic
    if index = invalid or index.count() < 2 then return invalid
    row = m.rows.content.getChild(index[0])
    if row = invalid then return invalid
    return row.getChild(index[1])
end function

sub itemFocused()
    showSummary(focusedItem(m.rows.rowItemFocused))
end sub

sub showSummary(item as Dynamic)
    if item = invalid then return
    m.top.findNode("headline").text = item.title
    m.top.findNode("summary").text = item.description
end sub

sub itemSelected()
    m.selected = focusedItem(m.rows.rowItemSelected)
    if m.selected = invalid then return
    setDetail(true)
end sub

sub setDetail(show as Boolean)
    m.detail = show
    for each id in ["detailBg", "detailTitle", "detailText", "actions"]
        m.top.findNode(id).visible = show
    end for
    if show
        m.top.findNode("detailTitle").text = m.selected.title
        m.top.findNode("detailText").text = m.selected.description
        m.actions.setFocus(true)
    else
        m.rows.setFocus(true)
    end if
end sub

sub actionSelected()
    choice = m.actions.buttonSelected
    if choice = 0
        if m.selected.url = "" then return
        m.player.content = m.selected
        m.player.visible = true
        m.player.setFocus(true)
        m.player.control = "play"
    else if choice = 1
        toggleSaved(m.selected)
    else
        setDetail(false)
    end if
end sub

sub toggleSaved(item as Dynamic)
    if item = invalid then return
    if m.saved.DoesExist(item.id)
        m.saved.Delete(item.id)
    else
        m.saved[item.id] = true
    end if
    m.registry.Write("myList", FormatJson(m.saved))
    m.registry.Flush()
    buildRows()
end sub

sub playerState()
    if m.player.state = "finished" or m.player.state = "error"
        failed = m.player.state = "error"
        m.player.visible = false
        m.actions.setFocus(true)
        if failed then m.top.findNode("detailText").text = "Playback failed. Check stream availability, codec support and your network. Back returns to browsing."
    end if
end sub

function onKeyEvent(key as String, press as Boolean) as Boolean
    if not press then return false
    if key = "back"
        if m.player.visible
            m.player.control = "stop"
            m.player.visible = false
            m.actions.setFocus(true)
            return true
        else if m.detail
            setDetail(false)
            return true
        end if
    else if key = "options" and not m.detail
        toggleSaved(focusedItem(m.rows.rowItemFocused))
        return true
    end if
    return false
end function
