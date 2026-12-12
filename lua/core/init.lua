-------------
-- Plugins --
-------------
require ('core.plug-bootstrap')
require ('core.leader')
require ('core.plug')

-------------
-- Configs --
-------------
if not vim.g.plug_bootstrapping then
  require ('core.set')
  require ('core.lsp')
  require ('core.completion')
  require ('core.pconf')
  require ('core.ui')
  require ('core.conf')
end
