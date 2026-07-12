-- ServerScriptService > HistoryManager (ModuleScript)

local HistoryManager = {}

local pendingSnapshot = nil
local lastSnapshot = nil

function HistoryManager.capture(snapshot)
	-- 操作前の状態を仮保存する
	pendingSnapshot = snapshot
end

function HistoryManager.commit()
	-- 仮保存した履歴を確定する
	if pendingSnapshot then
		lastSnapshot = pendingSnapshot
		pendingSnapshot = nil
	end
end

function HistoryManager.cancel()
	-- 仮保存した履歴を破棄する
	pendingSnapshot = nil
end

function HistoryManager.getLastSnapshot()
	-- 最後の履歴を取り出す
	return lastSnapshot
end

function HistoryManager.hasHistory()
	return lastSnapshot ~= nil
end

function HistoryManager.clear()
	-- 履歴を消す
	pendingSnapshot = nil
	lastSnapshot = nil
end
function HistoryManager.popLastSnapshot()
	-- 最後の履歴を取り出し、履歴から削除する
	local snapshot = lastSnapshot
	lastSnapshot = nil
	return snapshot
end

return HistoryManager