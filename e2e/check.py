import sys, email, email.policy
raw = open(sys.argv[1], 'rb').read(); m = email.message_from_bytes(raw, policy=email.policy.default)
longest = max(len(x) for x in raw.split(b'\r\n'))
print('longest line', longest, '| subject length', len(m['Subject']), '| To', len(m['To'].addresses), '| CC', len(m['CC'].addresses))
assert longest <= 998 and len(m['Subject']) > 1100 and m['Subject'].endswith('END') and len(m['CC'].addresses) == 45
