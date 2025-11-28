resource "azurerm_cdn_endpoint" "CVCDNEndpoint" {
  content_types_to_compress     = ["application/eot", "application/font", "application/font-sfnt", "application/javascript", "application/json", "application/opentype", "application/otf", "application/pkcs7-mime", "application/truetype", "application/ttf", "application/vnd.ms-fontobject", "application/x-font-opentype", "application/x-font-truetype", "application/x-font-ttf", "application/x-httpd-cgi", "application/x-javascript", "application/x-mpegurl", "application/x-opentype", "application/x-otf", "application/x-perl", "application/x-ttf", "application/xhtml+xml", "application/xml", "application/xml+rss", "font/eot", "font/opentype", "font/otf", "font/ttf", "image/svg+xml", "text/css", "text/csv", "text/html", "text/javascript", "text/js", "text/plain", "text/richtext", "text/tab-separated-values", "text/x-component", "text/x-java-source", "text/x-script", "text/xml"]
  is_compression_enabled        = true
  is_http_allowed               = true
  is_https_allowed              = true
  location                      = "global"
  name                          = "redacted"
  optimization_type             = null
  origin_host_header            = "redacted.z33.web.core.windows.net"
  origin_path                   = null
  probe_path                    = null
  profile_name                  = "redacted"
  querystring_caching_behaviour = "BypassCaching"
  resource_group_name           = "redacted"
  tags                          = {}
  origin {
    host_name  = "redacted.z33.web.core.windows.net"
    http_port  = 80
    https_port = 443
    name       = "default-origin-3748b2c"
  }
}