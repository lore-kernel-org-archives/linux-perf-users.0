Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798252143;
	b=01Vc3EgOxrc9Ies4jrjXHFwXZPLiDrSZ7Gy6zI0KP82dMET/uYaV1zheqlo6OvGBK+hY
	 dRIQAJajfmkc/WdsAXT3zUHUnV25RF302WPY0KryGoccbs9sCquM4ONgUKi3L9k+l1BwA
	 nnkFAxaXtd78IHK98sP7VeDqDzuaLHKhfnD05l6u2+GJtA/2m3pPQsg5o7/lD4OEuwzp0
	 Mxs88xLFAxxcqHTG0uuJH+RSL70/s2tJ/O3OwAImznspy9eG+lEf8ndkqmQyxwlZgi41G
	 Q4kyZZadje1ZSnbBWWWIWS/TSPE1SO2j/U5qZa/YH6oIZa+2TAzTHVuZ+QXqc6Effrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798252143;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NjMyUfPSMlHpk78xZK1diKso2A5xPv5GHEhr8Ai5pQc=;
	b=BDcLQezUT+xiXx6N8C0sciK0SW6sToesn39lySt5iF/lA5JQ+ZtiaqY6BLL/5vnvtfo9
	 IwXHwhDjiauaO9m+MNQpbNCah6wyy7siH3UtCA7ckgMpP3Nj897ZHYEu42fji+VgAQXTZ
	 p+N4Xe8EVXxH3I5nFAkZyvAZZ3UieJDyzwCtVd/B78ELTN1UUTAT2SZRUp8GGhzeHXHCV
	 fkpHBc8rDtzAEP7Uv4DOBplSJEDcDm9e5h6Fb1NXg/weIP2IU4N2HV2WGIylHvqT3Svln
	 248Qt+DiDUgKHcmZUHdA+st4q6czgC4f11Bz/lHvuvsA0EmGOJyMQnNrvchGaTd+EKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omm8UZS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262BB606A31A
	for <linux-perf-users@vger.kernel.org>; Sat, 26 Dec 2026 02:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omm8UZS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4B751F000D9;
	Sat, 26 Dec 2026 02:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798252142;
	bh=NjMyUfPSMlHpk78xZK1diKso2A5xPv5GHEhr8Ai5pQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=omm8UZS+mH4++buIter8MXTmAP8mlS6MWn35HnbCrg+L15PQLTMTK3V2uHnoGfWpa
	 ma0cUtEkJy0PA0AVa2TSJoGjzdhTX2yF2uQtMnVjDBwEJZ4HaqB1DdK3IGogzBwFYv
	 Pt1q/IIy6ExaM6IC4yH+8OH6PS6/Rfxs+2csXP2gFt/fFmsvNDL2Q9y9ce7yrvAnXQ
	 U0njWZKu/O39uze8VqHRzFSTxYYAZVRZhp4ktbw5qDKeiYDpR7jLs2/zE05P7osWMy
	 CYx9V+u57pz+pXhBZYE4QlzsWzI1D6eFs8nd8PdA5R29Ip6bUTxKvsvGMJlZRcmx3r
	 4zsEq2L4wyEvg==
Message-ID: <sashiko-outbox-288601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf tools: Stop embedding source path via DOCDIR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jeffy Chen" <jeffy12354@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <ay8koSS1PXOMEbVH@example.org>
References: <ay8koSS1PXOMEbVH@example.org>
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
Date: Sat, 26 Dec 2026 02:29:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] perf: report__browse_hists() breaks tips.txt lookup for O=3D
  builds
- [Low] perf: off-by-one buffer size passed to perf_exe() in
  report__browse_hists()
- [Low] perf: missing explicit stdio.h and string.h includes in
  builtin-report.c
--

commit c2ee8ed5e89929abafdad6b2cb2eea7bb4f26a21
Author: Jeffy Chen <jeffy12354@gmail.com>

perf tools: Stop embedding source path via DOCDIR

This commit drops DOCDIR, srcdir, and srcdir_SQ from the perf build and
derives the fallback tips.txt directory from perf_exe() at runtime in
report__browse_hists().

> diff --git a/tools/perf/builtin-report.c b/tools/perf/builtin-report.c
> index 8ca54463a84b3..b5b18a33aff67 100644
> --- a/tools/perf/builtin-report.c
> +++ b/tools/perf/builtin-report.c

[ ... ]

> @@ -59,6 +59,7 @@
>  #include <dlfcn.h>
>  #include <errno.h>
>  #include <inttypes.h>
> +#include <limits.h>
>  #include <regex.h>
>  #include <linux/ctype.h>
>  #include <signal.h>

[Severity: Low]
Should this also include <stdio.h> and <string.h> for the newly added
asprintf() and strrchr() calls?  Neither header is directly included in
builtin-report.c, so relying on transitive includes risks build breakage
across glibc and musl if indirect headers change.

> @@ -669,9 +670,19 @@ static int report__browse_hists(struct report *rep)
>  	path =3D system_path(TIPDIR);
>  	if (perf_tip(&help, path) || help =3D=3D NULL) {
>  		/* fallback for people who don't install perf ;-) */
> +		char exe[PATH_MAX];
> +		char *slash;
> +
>  		free(path);
> -		path =3D system_path(DOCDIR);
> -		if (perf_tip(&help, path) || help =3D=3D NULL)
> +		path =3D NULL;
> +		perf_exe(exe, sizeof(exe) - 1);

[Severity: Low]
Is sizeof(exe) - 1 off by one for perf_exe()?

perf_exe() already calls readlink("/proc/self/exe", buf, len - 1) to leave
room for the null terminator.  Subtracting 1 here shortens the limit to
PATH_MAX - 2 bytes, which can truncate a path at PATH_MAX and cause
strrchr() to strip the parent directory instead of the executable name.

> +		slash =3D strrchr(exe, '/');
> +		if (slash) {
> +			*slash =3D '\0';
> +			if (asprintf(&path, "%s/Documentation", exe) < 0)
> +				path =3D NULL;
> +		}
> +		if (!path || perf_tip(&help, path) || help =3D=3D NULL)
>  			help =3D strdup("Cannot load tips.txt file, please install perf!");
>  	}
>  	free(path);

[Severity: Low]
Does this break tips.txt lookup for uninstalled out-of-tree (O=3D) builds?

Out-of-tree builds do not copy Documentation/tips.txt into $(OUTPUT);
tools/perf/Makefile.perf creates a $(OUTPUT)/source symlink to
$(srctree)/tools/perf instead.  Checking only <exe_dir>/Documentation
causes uninstalled O=3D builds to display the fallback error message.

Falling back to <exe_dir>/source/Documentation, as open_scripts_directory()
in tools/perf/tests/tests-scripts.c does for tests/shell, would preserve
out-of-tree support without embedding the source path.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ay8koSS1PXOMEbVH@ex=
ample.org?part=3D1
