sub init()
    m.top.functionName = "fetchCatalog"
end sub
sub fetchCatalog()
    result = []
    if left(m.top.url, 8) <> "https://"
        m.top.result = result
        return
    end if
    port = CreateObject("roMessagePort")
    request = CreateObject("roUrlTransfer")
    request.SetMessagePort(port)
    request.SetCertificatesFile("common:/certs/ca-bundle.crt")
    request.InitClientCertificates()
    request.SetUrl(m.top.url)
    if request.AsyncGetToString()
        event = wait(10000, port)
        if type(event) = "roUrlEvent"
            if event.GetResponseCode() = 200
                parsed = ParseJson(event.GetString())
                if type(parsed) = "roArray"
                    for each entry in parsed
                        if type(entry) = "roAssociativeArray"
                            if entry.id <> invalid and entry.title <> invalid and entry.url <> invalid and entry.poster <> invalid and entry.description <> invalid and entry.kind <> invalid and entry.streamFormat <> invalid
                                if left(entry.url, 8) = "https://" and (entry.streamFormat = "hls" or entry.streamFormat = "mp4")
                                    result.push(entry)
                                end if
                            end if
                        end if
                    end for
                end if
            end if
        else
            request.AsyncCancel()
        end if
    end if
    m.top.result = result
end sub
