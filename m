Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521170;
	b=lmiATsiOWIjfSSdQtCbmbEktisqDzCm2hgeGzp0J65biJmQx96WZyuSjlflgFonWbLT+
	 pAnKBCc9XAgIs4/CJHsXTMG4v86HVb3tbO0/lmQOdQ9rlptabR91iDhB6qifDmy78VyPs
	 LWU+YBq+ip9jal2zPvca7oTi+ZFiXMqSe2cxw5joG7/OoMA6S4WijXBoTJLf0qN/ROS37
	 iVmErWuTnj1xBQSBFZwarazMqRfgdDla1ghYwG6CdvdmH/diizb6QGPOhoWVrsjy6KN2E
	 LYX4DAB+/qSsOyAVkQA+8mr4L2OmUyPBW9PHABRHFmpnopRHLaRKbDpEEee4ABY1Yyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521170;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CYnuY+tVSrni2VEl8fRksY+U4v0sVaKadV+0zX5ovHQ=;
	b=TWvfntgZ0jtCDZI+KO4jOIaHjS77S99U/suYcb9baEBQOTZc3FWTM+jRP5/nAeD58VHN
	 zKBk/itJYggcSDZFCXgIvIOWWP/pm5VVw6gO93HXDS7YQKAKNSe362NQjMSXa8GKiwN1I
	 p5S1hRjMGzjF3D3K7aixsy7Az3yF5KEHEQ6vwISrslJ89oKCrTqJS2OFHJESKVLMuxxXb
	 LA8bMpQFj+Q+1eQ6Se0yQe+F1NTEr5nqCxI3ke7yGiGfhwuDit/cRipMvUy9I3CvnboGD
	 hbjAoTTZA6aEcPLHFxJo1ltNS2bz/HYQRtFPrf8omJKneF8y+QgWiSCO8y6QNzxgC9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="S3ax7r/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDEB606A31D
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 15:26:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3ax7r/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8AC01F000D9;
	Thu, 17 Dec 2026 15:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797521170;
	bh=CYnuY+tVSrni2VEl8fRksY+U4v0sVaKadV+0zX5ovHQ=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S3ax7r/zJ9fPAyQO7ymXHj07fsdTo1wwHSa0oHodqMeNYpu1cddPvMa/cw8J+EsXM
	 bGLK9SAdQaBjzs42Ch46kDsWhSTgFLHmrbU6NZU6/0w6EOVqLeWDXLpYN0n1g2XmGX
	 gR5+G+LUdIsv+iJsTBNu8uGpy7uYAjRM+3ZBwZq9cYu8fungXSsV2qcTyAsx1Ykdxp
	 8aDDDI79FC1Eqr2h8j8lfaywfXPyiDmzxbzCPwlxjWIMFm6b2kFyDbwac26ngsnUw5
	 fazScBzZFVpXKoSIzXkqXsq0wc/2xtRVUGnSJfReyOfPs3XZViNZ4T8SpUhLTHyuDa
	 4VqMNxbULLExA==
Message-ID: <sashiko-outbox-275566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v30 1/3] perf evsel: Handle a group leader without a
 descriptor
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217150919.51959-2-takano32@gmail.com>
References: <20261217100702.3502292-1-takano32@gmail.com>
 <20261217150919.51959-1-takano32@gmail.com>
 <20261217150919.51959-2-takano32@gmail.com>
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
Date: Thu, 17 Dec 2026 15:26:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] perf: evsel__open_cpu() omits setting errno on early error
  returns
- [Low] perf: evlist__is_enabled() still skips group leaders without
  core.fd
--

commit 6b723ce843ab4c19fa75d1c0924393614452b65c
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf evsel: Handle a group leader without a descriptor

This commit updates get_group_fd() and evsel__open_cpu() to handle group
leaders without perf_event_open() descriptors, records leader open errors
in evsel->open_err, and drops the core.fd guard in __evlist__enable() and
__evlist__disable() so mixed PMU groups still walk their members.

> diff --git a/tools/perf/util/evlist.c b/tools/perf/util/evlist.c
> index c2402e4791b64..6a7bb83968b89 100644
> --- a/tools/perf/util/evlist.c
> +++ b/tools/perf/util/evlist.c

[ ... ]

> @@ -801,14 +801,14 @@ static void __evlist__disable(struct evlist *evlist=
, char *evsel_name, bool excl
>  			match =3D !evsel__strcmp(evsel__leader(pos), evsel_name);
>  		if (!match)
>  			continue;
> -		if ((!evsel__is_group_leader(pos) && !pos->merged_hybrid_group) || !po=
s->core.fd)
> -			continue;
> -		if (excl_dummy && evsel__is_dummy_event(pos))
> -			continue;
> -		pos->disabled =3D true;
> +		if (evsel__is_group_leader(pos) || pos->merged_hybrid_group) {
> +			if (excl_dummy && evsel__is_dummy_event(pos))
> +				continue;
> +			pos->disabled =3D true;
> =20
> -		for_each_group_member(member, pos)
> -			member->disabled =3D true;
> +			for_each_group_member(member, pos)
> +				member->disabled =3D true;
> +		}
>  	}
> =20
>  	/*

[Severity: Low]
Does evlist__is_enabled() also need to handle group leaders without
core.fd?

__evlist__disable() and __evlist__enable() now update disabled on leaders
with a NULL core.fd and their members, but evlist__is_enabled() still
skips any entry with !pos->core.fd as well as non-leader members.  When
evlist__disable_evsel() disables one event via --control while a
retire-latency event or a mixed group such as {retire_lat:R,duration_time}
remains active, evlist__is_enabled() returns false and marks the evlist
disabled, breaking subsequent evlist__toggle_enable() calls.

Dropping the !pos->core.fd check in evlist__is_enabled() alone would let
failed or unopened events report the evlist as enabled, so it would need
to check whether the leader or any member is open or supported.

[ ... ]

> diff --git a/tools/perf/util/evsel.c b/tools/perf/util/evsel.c
> index d060fca8090f6..e454b537e817a 100644
> --- a/tools/perf/util/evsel.c
> +++ b/tools/perf/util/evsel.c

[ ... ]

> @@ -3035,6 +3083,14 @@ static int evsel__open_cpu(struct evsel *evsel, st=
ruct perf_cpu_map *cpus,
> =20
>  	if (evsel__is_retire_lat(evsel)) {
>  		err =3D evsel__tpebs_open(evsel);
> +		/*
> +		 * evsel__tpebs_open() returns -1 on a failed pipe() or
> +		 * pthread_create(), and -ERR_RUN_COMMAND_* from
> +		 * start_command(); neither is an errno.  Report such a
> +		 * failure as -EIO.
> +		 */
> +		if (err =3D=3D -1 || err < -4095)
> +			err =3D -EIO;
>  		goto out;
>  	}

[ ... ]

>  out:
> -	if (err)
> +	if (err) {
>  		evsel->supported =3D false;
> +		evsel->open_err =3D -err;
> +	} else {
> +		evsel->open_err =3D 0;
> +	}
>  	return err;
>  }

[Severity: Medium]
Should the out: path also set errno =3D -err when err < 0?

When evsel__tpebs_open() fails and is normalized to -EIO here, or when
evsel__tool_pmu_open(), __evsel__prepare_open(), or the clockid fallback
returns a negative errno directly, evsel__open_cpu() records
evsel->open_err =3D -err for later group members without updating errno.

Callers such as __run_perf_stat() and record__open() ignore the specific
return value and inspect errno directly for weak-group splitting,
evsel__fallback(), and evsel__open_strerror(), so the failing event's
caller sees a stale or zero errno and can miss fallback or print a
misleading error message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217150919.5195=
9-1-takano32@gmail.com?part=3D1
