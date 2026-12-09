-- Podman Quadlet snippets

---@module 'luasnip'

local util = require 'plugins.snippet.util'

local s = util.snippet_subtype {
  cond = function() return vim.api.nvim_buf_get_name(0):match 'containers' end,
}

local function publish() return fmt('PublishPort={}:{}', { i(1, 'host'), i(2, 'ct') }) end

-- stylua: ignore start
return {
	s({trig = 'quadlet', desc = 'New Quadlet template'}, fmt([[
		# vim: ft=systemd

		[Unit]
		Description={}

		[Service]
		Restart={}

		{}
	]], {
		i(1),
		c(2, {
			t 'on-failure',
			t 'on-abnormal',
			t 'on-success',
			t 'always',
		}),
		c(3, {
			sn(nil, fmt([[
				[Container]
				Image={}
				{}
				{}
			]], {
				i(1),
				c(2, {
					d(1, function()
						local dir = vim.fs.basename(vim.fs.dirname(vim.api.nvim_buf_get_name(0)))
						return sn(nil, fmt('Pod={}.pod', { i(1, dir) }))
					end),
					sn(nil, publish()),
				}),
				i(0),
			})),
			t '[Volume]',
			sn(nil, fmt([[
				[Pod]
				{}
			]], { sn(1, publish()) })),
		}),
	})),

	s({trig = 'port', desc = 'Publish port(s) (host:container)'}, publish()),

	s({trig = 'secret', desc = 'Podman secret'}, fmt('Secret={}{}', {
		i(1, 'secret-name'),
		c(2, {
			sn(nil, fmt(',type=env,target={}', { i(1, 'SECRET') })),
			sn(nil, fmt(',type=mount,target={}', { i(1, 'secret') })),
			t '',
		}),
	})),

	s({trig = 'vol', desc = 'Volume mount'}, fmt('Volume={}', {
		c(1, {
			sn(nil, fmt('{}.volume:/{}', { i(1, 'volname'), r(2, 'ct-dir', i(2)) })),
			sn(nil, fmt('{}:/{}', { i(1, 'dir'), r(2, 'ct-dir', i(2)) })),
			sn(nil, fmt('{}', { r(1, 'ct-dir', i(1)) })),
		}),
	})),

	s({trig = 'health', desc = 'Container Healthcheck'}, fmt([[
		Notify=healthy
		HealthCmd={}
		{}
	]], {
		i(1),
		c(2, {
			sn(nil, fmt('HealthInterval={}', r(1, 'interval', i(1, '1m')))),
			sn(nil, fmt([[
				HealthInterval={}
				HealthTimeout={}
			]], {
				r(1, 'interval', i(1, '1m')),
				r(2, 'timeout', i(1, '10s')),
			})),
			sn(nil, fmt([[
				HealthInterval={}
				HealthTimeout={}
				HealthRetries={}
			]], {
				r(1, 'interval', i(1, '1m')),
				r(2, 'timeout', i(1, '10s')),
				r(3, 'retries', i(1, '5')),
			})),
		}),
	})),

}, { -- Autosnippets
}
-- stylua: ignore end

-- vim: noet sta sw=2 ts=2 sts=-1
