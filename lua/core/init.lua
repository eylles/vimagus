require ('core.plug-bootstrap')
require ('core.leader')
require ('core.plug')

if not vim.g.plug_bootstrapping then
  require ('core.set')
  require ('core.pconf')
  require ('core.conf')
end
