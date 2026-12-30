import sys, time
from aiosmtpd.controller import Controller
class H:
    async def handle_DATA(self, server, session, env):
        open(sys.argv[1], 'wb').write(env.content); print('ACCEPTED', len(env.rcpt_tos), 'recipients', flush=True); return '250 OK'
c = Controller(H(), hostname='127.0.0.1', port=2525); c.start(); time.sleep(600)
