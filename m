Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666398;
	b=5Le49inc93MxRbvpwpT5t4edbE3WrbIQm2MDgZLWfydUyd9MBNczYbqszSW/xjoSq5/K
	 ATbshxYb1pJjk3gfYI2iy8MOOlLEsXZTR7V/yUtBrv5p82qXkynDz1sAprZy6IQ4V4oLG
	 iSLte5IjLNysx3hl77kYIHSUbJdG/PZtI0GzoaE3DiWTHjygnosjvpPwtHxxbZSqThm/5
	 k7pijh1CH+DgcdYc02K9kE6BlLY60+Kum9wCknAgU27UeVMyUQ6cWUh3hHwTCpyDkq8Rz
	 VoIxQ2tzgsjDnJmdP+2bZvMyI3JLR9sx4rzvqNnJ1NCiy/CJuscS1WkbaZcVuOyTCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666398;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=eo8TTTZcY2sk7dipqPV0lRCKxUBPi5OsmMfFz2mOm1s=;
	b=Ajm84SpyUxnDUQ191so9jMcMipcW0JnEBn482+d3Ra0HS/Fi0wmx84aZZwTgMnv2nxLj
	 HbwVVTREPNYQ/y+Q3eu3oBRRHqzZPf6pqdgpvd0g8J+gM+dTwxYeNnUmBvvT/voNIGsb0
	 tu1rls+b89GBOAf/U1um0PLRXRfLXzvaUKib9lTZSnO3bFXQZEvNE1gfZ9B/mGYJ6i9uQ
	 GpU4fLmqWb2Q+BLewMIyyozskbsTi1+FKSEIOnmH5UEgM3ZkcqFsDu7wYbpdVPKRAoRJA
	 oK0enLrgfRFolSE2lynMcAhkCe3WZqSJX2S3SALQWKgrYy6GNEdsIMC1SiN95+G4XtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHXRP+vq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0DE606A31D
	for <linux-perf-users@vger.kernel.org>; Mon,  7 Dec 2026 17:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHXRP+vq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 997841F0093B;
	Mon,  7 Dec 2026 17:59:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666398;
	bh=eo8TTTZcY2sk7dipqPV0lRCKxUBPi5OsmMfFz2mOm1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZHXRP+vqE15YENXRYmwAkt6ygyy4hGeZznOBUXCNRPSV8y5vlTrzJ7o/Af5y0TteW
	 H8ALiAQ367OKSjvqCFz65PM0lxJVRtKchzeiHl1iyMUgVuu4GiNFYVFx+53to849WB
	 Oh5Lj0qKzspFmcmq6Biha4MKZqpHx4O1U53avYAr1Pll6OpQ3L8mFe1gQ9sQDb/9q6
	 cHtdMnOT1cZunT3ooBPzWNFfBkfHvKz4vD+Vpn915LLrwmxcv9o/jBfQOrXo/+0LoW
	 J0YWfBj+PQssLyChX3RrFwDmpcfJm/K91blHj1aiokov1tQwTcJim0vq/E+c3PqWzE
	 rlmaMUSJIPGcA==
Message-ID: <sashiko-outbox-254676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/4] perf python: Compress the traces of the perfetto
 script
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lalit Maganti" <lalitmaganti@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261207161601.1483420-5-lalitmaganti@gmail.com>
References: <20261207161601.1483420-1-lalitmaganti@gmail.com>
 <20261207161601.1483420-5-lalitmaganti@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:59:58 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] perf python: main() unlinks args.output unconditionally on
  convert() errors
- [Medium] perf test: script_perfetto.sh never verifies requested
  compression format
- [Low] perf test: unhandled BrokenPipeError in script_perfetto.sh
  decompress()
--

commit a7c9c18c12f7c7d57a889ade9dc9cca68d7af42f
Author: Lalit Maganti <lalitmaganti@gmail.com>

perf python: Compress the traces of the perfetto script

This commit adds zstd and gzip compression support to
tools/perf/python/perfetto.py via a -c/--compression option, appends a
matching default file extension when -o is omitted, and updates the
shell test to exercise the supported compression modes.

> diff --git a/tools/perf/python/perfetto.py b/tools/perf/python/perfetto.py
> index 1fae760ed2815..e231e755fabc9 100755
> --- a/tools/perf/python/perfetto.py
> +++ b/tools/perf/python/perfetto.py

[ ... ]

> @@ -594,16 +629,31 @@ def main() -> int:

[ ... ]

>      try:
> -        writer =3D convert(args.input, args.output)
> +        writer =3D convert(args.input, args.output, compression)
>      except (OSError, TypeError, ValueError) as err:
>          # The perf module reports events it cannot handle as TypeError or
>          # ValueError. Do not leave a truncated trace behind.

[Severity: Medium]
Can main() delete pre-existing files or crash when convert() fails?

In main(), the error handler unlinks args.output without checking
whether convert() created a regular file:

tools/perf/python/perfetto.py:main():
        if os.path.exists(args.output):
            os.unlink(args.output)
        return 1

If -o points to a read-only file in a writable directory, open() fails
with PermissionError and main() unlinks the existing file; as root with
-o /dev/null and a failing perf.data(), it unlinks /dev/null.  If
args.output is a directory, os.unlink() raises an uncaught OSError.

In addition, convert() opens and truncates output_path before opening
input_path with perf.data(input_path), so a missing input destroys an
existing output file.  Opening the input first and only unlinking a
newly created regular file (catching OSError) would avoid these issues.

> diff --git a/tools/perf/tests/shell/script_perfetto.sh b/tools/perf/tests=
/shell/script_perfetto.sh
> index 87797b3779221..503563d77982a 100755
> --- a/tools/perf/tests/shell/script_perfetto.sh
> +++ b/tools/perf/tests/shell/script_perfetto.sh
> @@ -47,25 +47,51 @@ if ! perf record -o "${perfdata}" -e cpu-clock -g -- =
perf test -w noploop > /dev

[ ... ]

> +# Writes a trace of any compression the script supports, decompressed, t=
o stdout.
> +decompress() {
> +  "${PYTHON}" - "$1" <<'PYEOF'
> +import gzip, importlib, sys
> +data =3D open(sys.argv[1], 'rb').read()
> +if data[:2] =3D=3D b'\x1f\x8b':
> +    data =3D gzip.decompress(data)
> +elif data[:4] =3D=3D b'\x28\xb5\x2f\xfd':
> +    data =3D importlib.import_module('compression.zstd').decompress(data)
> +sys.stdout.buffer.write(data)
> +PYEOF
> +}

[Severity: Medium]
Does decompress() verify that the trace actually uses the requested
compression format?

Because it auto-detects gzip or zstd from the magic bytes and passes
anything else through unchanged, a regression where --compression gzip,
zstd, or auto writes uncompressed data (or auto picks gzip instead of
zstd on Python 3.14+) passes silently.

In addition, test_compression() always passes -o "${trace}", so the
default output file extensions are never exercised.  Passing the
expected compression mode into decompress() and asserting the matching
magic bytes would verify each format.

[ ... ]

> +  # Interned strings are stored as is in the trace, so the source of the
> +  # samples, the event and the symbol of the workload must all be in the=
re.
> +  for expected in linux.perf cpu-clock noploop; do
> +    if ! decompress "${trace}" | grep -qa "${expected}"; then
> +      echo "perf script perfetto test [Failed: no ${expected} in ${compr=
ession} trace]"
> +      return 1
> +    fi
> +  done

[Severity: Low]
Will this pipe trigger an unhandled BrokenPipeError traceback in
decompress()?

Because linux.perf, cpu-clock, and noploop appear at the start of the
trace and the uncompressed 1-second noploop trace exceeds the 64 KiB
pipe buffer, grep -qa exits after the first chunk and closes the pipe
while Python is still in sys.stdout.buffer.write(data).

This prints BrokenPipeError tracebacks to stderr on every iteration (and
fails under pipefail) while decompressing the trace three times per
mode.  Decompressing once to a temporary file or checking the expected
strings directly in Python avoids both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207161601.1483=
420-1-lalitmaganti@gmail.com?part=3D4
