local M = {}

---@module 'battery.battery'

---@class ParserModule
---@field check fun(): boolean
---@field get_battery_info_job fun(battery_status: BatteryStatus): any

-- Keep this list ordered to control priority when multiple parsers work.
-- For example on Linux both `powersupply` and `acpi` often succeed; we want the
-- more reliable sysfs-based parser to win consistently.
---@type { method: string, module: ParserModule }[]
M.parsers = {
  { method = 'powershell', module = require('battery.parsers.powershell') },
  { method = 'pmset', module = require('battery.parsers.pmset') },
  { method = 'powersupply', module = require('battery.parsers.powersupply') },
  { method = 'acpi', module = require('battery.parsers.acpi') },
  { method = 'termux_api', module = require('battery.parsers.termux-api') },
  { method = 'wsl', module = require('battery.parsers.wsl') },
}

return M
