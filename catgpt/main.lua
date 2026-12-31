local mod = RegisterMod('CatGPT', 1)
mod.rngShiftIdx = 35

-- usage: catgpt message
-- usage: >message
function mod:onExecuteCmd(cmd, parameters)
  cmd = string.lower(cmd)
  if string.sub(cmd, 1, 1) == '>' then
    parameters = string.sub(cmd .. ' ' .. parameters, 2)
    cmd = 'catgpt'
  end
  
  parameters = mod:trim(parameters)
  if cmd == 'catgpt' and parameters ~= '' then
    local rand = Random()
    local rng = RNG()
    rng:SetSeed(rand <= 0 and 1 or rand, mod.rngShiftIdx)
    local word = rng:RandomFloat() < 0.1 and 'purr' or 'meow'
    local words = {}
    for i = 0, rng:RandomInt(12) do
      table.insert(words, word)
    end
    if REPENTOGON then
      Console.PrintWarning('\u{f6be} ' .. table.concat(words, ' '))
    else
      print('=^.^= ' .. table.concat(words, ' ')) -- =^_^=
    end
  end
end

-- http://lua-users.org/wiki/StringTrim
function mod:trim(s)
  return string.match(s, '^%s*(.-)%s*$')
end

mod:AddCallback(ModCallbacks.MC_EXECUTE_CMD, mod.onExecuteCmd)

if REPENTOGON then
  function mod:onConsoleAutocomplete(cmd, parameters)
    cmd = string.lower(cmd)
    
    if cmd == 'catgpt' or cmd == '>' then
      return { 'message', 'question' }
    end
  end
  
  Console.RegisterCommand('catgpt', 'Talk to CatGPT', 'Talk to CatGPT', true, AutocompleteType.CUSTOM)
  Console.RegisterCommand('>', 'Talk to CatGPT', 'Talk to CatGPT', true, AutocompleteType.CUSTOM)
  
  mod:AddCallback(ModCallbacks.MC_CONSOLE_AUTOCOMPLETE, mod.onConsoleAutocomplete)
end