Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797505559;
	b=3GZSnzyVrNj60TFpAnWy04WiOCC6QZo7L90B9XYeAwSrfPKQB19/iaVMqMO10NBvUXHx
	 5S2APcprsUOM6xntNbryMn/rhW01/0nJdEaNTParCG+PlXc/FrZMG2fzQBFQ58IZ6B6Is
	 +ik/k4O5ijG9w8vpCWJQjaFarxFPvYQix1r+6n2MuyYIWobkCJCbrnfjf+grNNdeu1mVu
	 3FQDyBWpcvD/bxn0JzL7OMdJfsdjjsLWM+dyx+tv1PRNapvsBisVVi0usBQaXud4y4FzD
	 +mQs3pUxOHA4HMjUZXljoJ82xT8wzo1PGVfy/zMWQkVAjVuZH2Ju5pXaNpQQF91STNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797505559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qxXNB9bDzfj+X762g7MJIknrgYEg6Fq2uwwB6lGY/FU=;
	b=BnYB28H7uOgLusOI1F9IrPz4Y18F1imdo7u4htHnRBGXTdNDMB95ofAcd+KmB4RAUNoY
	 x6mrcK/7+6swZb8PGAJ6zFbKXT3rY33WHF8KfTlZEkluXJ3nAxsRwl+6RzwZ7LVwv7NQo
	 REt304rR1cp6RX4/ihlgQ8d3+aCrJ1TuZMlSckPYLKJb7t79YWKHQ/Y3ynNxNknos6mX0
	 15Oh4oX/+LNEMuUi0m2Hq94NhsQWDgQWAv2NokxWo4EG1eVWf5mCVlVW79N7aa3Y8aUov
	 qZLBjULyydx5cRXVJxpiq1J7vgUdFPS4cRucDmS4mkvEsMkeXZDpHVod1CLUWZqUnVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czpwItpi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A823606A32E
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 11:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czpwItpi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 853C01F00936;
	Thu, 17 Dec 2026 11:05:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797505558;
	bh=qxXNB9bDzfj+X762g7MJIknrgYEg6Fq2uwwB6lGY/FU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=czpwItpiJ618OTHey6NjP4Mn4iu0gNn88y12iS57eom6mysX7k79FnEs1A/ccMS8B
	 L8vUiFJNMtfZJ9lUVxaO/ogjguJGtdYg14lzt/uVma9PDVmTH4IVvIAqwtdVxXMmUi
	 Kctf7GD55hO6Z3V0SYmEXaX2ENkjt0I1h3znsAo0A6uRcZQC9OqnvoEKEPASz+pmBJ
	 JPCM3SZ5z8OFW2T93XX8geN1cvU4U1Nw4/MIcQFfqK5B/J+xZxQjDYFhtkCbcSdb7C
	 78GRpHgm1lBgHX0tfarx8h8cZH3pOMPpJnzmEIhD3BulsYKI0AWwBc7k1ome/ay6PO
	 NDthAAk4CduvQ==
Message-ID: <sashiko-outbox-275098@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf stat: Escape cgroup names in JSON output
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ng Tian Xun" <luckilystar08@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <179750500531.93986.1552729946860004907@gmail.com>
References: <20261217084213.30781-1-luckilystar08@gmail.com>
 <179750500531.93986.1552729946860004907@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 11:05:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf stat: per-byte write syscalls on stderr in
  fprint_json_string()
--

commit bf56cef77bf6c6f87fc97c880ec0d78040caf70c
Author: Ng Tian Xun <luckilystar08@gmail.com>

perf stat: Escape cgroup names in JSON output

This commit moves the JSON string escaping helper out of perf data convert
into a shared fprint_json_string() helper, treats characters as unsigned so
UTF-8 bytes are preserved, and uses it to escape cgroup names in perf stat
JSON output.  It also adds a shell test covering cgroup name round trips.

> diff --git a/tools/perf/util/stat-display.c b/tools/perf/util/stat-displa=
y.c
> index b337cc23f4131..e12fe0fce6237 100644
> --- a/tools/perf/util/stat-display.c
> +++ b/tools/perf/util/stat-display.c
> @@ -236,7 +236,8 @@ static void print_cgroup_csv(struct perf_stat_config =
*config, const char *cgrp_n
> =20
>  static void print_cgroup_json(struct outstate *os, const char *cgrp_name)
>  {
> -	json_out(os, "\"cgroup\" : \"%s\"", cgrp_name);
> +	json_out(os, "\"cgroup\" : ");
> +	fprint_json_string(os->fh, cgrp_name);
>  }
> =20
>  static void print_cgroup(struct perf_stat_config *config, struct outstat=
e *os,
> diff --git a/tools/perf/util/string.c b/tools/perf/util/string.c
> index c0e927bbadf6f..2508345f9beae 100644
> --- a/tools/perf/util/string.c
> +++ b/tools/perf/util/string.c
> @@ -458,3 +458,43 @@ char *strreplace_chars(char needle, const char *hays=
tack, const char *replace)
> =20
>  	return new_s;
>  }
> +
> +// Outputs a JSON-encoded string surrounded by quotes with characters es=
caped.
> +void fprint_json_string(FILE *out, const char *str)
> +{
> +	const unsigned char *s =3D (const unsigned char *)str;
> +
> +	fputc('"', out);
> +	for (; s && *s; s++) {
> +		switch (*s) {
> +		case '"':
> +			fputs("\\\"", out);
> +			break;
> +		case '\\':
> +			fputs("\\\\", out);
> +			break;
> +		case '\b':
> +			fputs("\\b", out);
> +			break;
> +		case '\f':
> +			fputs("\\f", out);
> +			break;
> +		case '\n':
> +			fputs("\\n", out);
> +			break;
> +		case '\r':
> +			fputs("\\r", out);
> +			break;
> +		case '\t':
> +			fputs("\\t", out);
> +			break;
> +		default:
> +			if (*s < 0x20)
> +				fprintf(out, "\\u%04x", (unsigned int)*s);
> +			else
> +				fputc(*s, out);
> +			break;
> +		}
> +	}
> +	fputc('"', out);
> +}

[Severity: Medium]
Can calling fputc() per byte in fprint_json_string() cause a write(2) sysca=
ll
per character when perf stat writes JSON to stderr?

cmd_stat() defaults stat_config.output to stderr, which is unbuffered even
when redirected.  Before this change, print_cgroup_json() used a single
fprintf() via json_out(), which buffers formatted output; now each cgroup
field issues roughly strlen(cgrp_name) + 3 mostly 1-byte write(2) syscalls.

With long systemd or container cgroup paths across many cgroups, events, or
intervals (-I), this adds syscall overhead to perf stat and can perturb
measurements.  Writing contiguous unescaped runs with fwrite(), or buffering
in a small stack buffer before flushing, would avoid the per-byte writes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179750500531.93986.=
1552729946860004907@gmail.com?part=3D1
