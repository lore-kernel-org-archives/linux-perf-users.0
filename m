Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796190507;
	b=PciCgdYD/cGmbufn6lXadFuSStOAm77ngKh9coGgz18YkqLkhCkn3EtB6lNAEQR/Pm7F
	 uJYmFqlOqvYs5ZQi3GCZ2Pqo4mvwjhCZlc7OLNdvL4mXwIaT5G1F498GjYGwu/lE763If
	 lzfpqXuDEJh7bQ4BAfgFh9ziOYZ7N0LIrWStpqXkcuCTuiDqTe83meyK9PnPYxttX4x3N
	 rxzzh5D7GhRSc3NO0LNoTdmc5K+Y6E2qUbRsw8CzniY+CHXd9tnRk968m0ktNtT+VWt1a
	 YXdv6CnMigxqL1+K2unBC/TvllGi+knsgkR9+vA0YWdNpGqwDXah6TS9U1HOVjxaoVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796190507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ixze2lbpnQjrjCBAtYXbmEmO2vCO8j+TUhKw1PGf1OM=;
	b=i2UG4aFDKBdbhpIHx8fLvonGToLPItY8vuzn2n8QbN9CJeq9McoGc+/1qHaVd/2njnzb
	 1rcgoIF3fNtNyDsyQNEgW3fq/W1htnjmNWVkZXQcuxN+Xv8pf0Rt9pdewKXwWHbc23aiy
	 O7xme2ZFUJ78kU0NoseqNjU8izZAto/biEZin0S2kvBIwWClHH5YDmvJEqJkIKyRa+VGZ
	 BMpEkTZgutd5xfNt5NjSCiPF5Lira7OoyEcDGknaW5STPcVWdpBkpUVDg5yqIoGFHSXtP
	 bLqu9+V6P5ZG7/dme6HBroFVFWk6OKUUFISslsPVE1x5JbG3NQLb3zq+2XYGMxO6FzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhhiES1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40756606A33C
	for <linux-perf-users@vger.kernel.org>; Wed,  2 Dec 2026 05:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhhiES1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF5271F000C1;
	Wed,  2 Dec 2026 05:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796190506;
	bh=ixze2lbpnQjrjCBAtYXbmEmO2vCO8j+TUhKw1PGf1OM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OhhiES1wJ+HIKsZz0dpSZ0gaZCp8CSZyFL18y/EjhC77+RXSHnhCQQT+R5TtPMafE
	 SmgGjXLLEEXQGxO1B6En9b0f0XGbc3Addu1urr9FPerORSxQ+1YUCAvxHT2KTdGNZz
	 1kvqH5b1E9IOFiMgg+rr8NWzgJIIMPaYUyfMEcEhhrlrTBCCsC+6wqO3fvxbKsVmoz
	 gtRVigza0YlOSSkH7irBIAfQYoZHctFS26c8XPG5cHpkCMfHzoPMcwUQr8Ci8VqYwV
	 3xqrM/Eou50iNoPosvEgFOXEpbWimeMqcNRo3kk9m/PD602Ck6b3NTmrXORDDxYzkh
	 lKNWe9HUw/vJg==
Message-ID: <sashiko-outbox-244926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12] perf stat: Refuse a group mixing tool and kernel
 events
Reply-To: sashiko-reviews@lists.linux.dev
To: "TAKANO Mitsuhiro" <takano32@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261202053312.2695722-1-takano32@gmail.com>
References: <20261201235504.2534857-1-takano32@gmail.com>
 <20261202053312.2695722-1-takano32@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 05:48:26 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf test stat+tool_group.sh: broken CPU 0 online regex and
  hybrid -C 0 check
--

commit dbb64e30a3f97e6dcaad829ae91a667bf57836b8
Author: TAKANO Mitsuhiro <takano32@gmail.com>

perf stat: Refuse a group mixing tool and kernel events

This commit makes perf stat reject event groups that mix non-perf_event_open
events (such as tool, hwmon, or drm events) with kernel events, updates
get_group_fd() and evsel enable/disable paths to handle members without file
descriptors, and adds a shell test covering tool event groups.

Link: https://lore.kernel.org/all/sashiko-outbox-227849@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-231330@kernel.org/
Link: https://lore.kernel.org/all/sashiko-outbox-232396@kernel.org/
Link: https://lore.kernel.org/all/20261111-tool-pmu-leader-v2-1-3faa0fb98c5=
1@gmail.com/
Link: https://lore.kernel.org/all/awC_aZXD5FBGu4mO@google.com/
Link: https://lore.kernel.org/all/awTXdgY38s2bijW5@google.com/
Link: https://lore.kernel.org/all/20261123071913.653315-7-irogers@google.co=
m/

> diff --git a/tools/perf/tests/shell/stat+tool_group.sh b/tools/perf/tests=
/shell/stat+tool_group.sh
> new file mode 100755
> index 0000000000000..4a2aae62321c0
> --- /dev/null
> +++ b/tools/perf/tests/shell/stat+tool_group.sh
> @@ -0,0 +1,386 @@

[ ... ]

> +# -C keeps the CPU map the user asked for.  With one CPU both the tool e=
vent
> +# and the kernel event sit on it, so evlist__check_cpu_maps() has nothin=
g to
> +# split and the group reaches the check.  A CPU that is offline, or that=
 the
> +# PMU does not cover, makes perf stat warn and split the group instead.
> +if grep -qE '(^|,)0(,|$)' /sys/devices/system/cpu/online 2>/dev/null; th=
en
> +  refused '{cycles,duration_time}' duration_time -C 0
> +else
> +  echo "CPU 0 is not online, cannot test -C  [Skipped]"
> +  skipped=3D$((skipped + 1))
> +fi

[Severity: Medium]
Does this regex ever match when CPUs 0 and 1 are both online?

/sys/devices/system/cpu/online formats contiguous online CPUs as hyphenated
ranges such as 0-7, so '(^|,)0(,|$)' fails to match the hyphen after 0 and
skips the -C 0 test on any multi-CPU system where CPU 1 is also online
(matching '(^|,)0([,-]|$)' or checking /sys/devices/system/cpu/cpu0/online
would catch range output).

Also, on hybrid systems where the first sorted core PMU does not cover CPU 0
(for example, cpu_atom on CPUs 8-15 sorted before cpu_core on CPUs 0-7),
duration_time in '{cycles,duration_time}' is grouped with cpu_atom/cycles/
by the parser, and under -C 0 evlist__check_cpu_maps() splits the group
because cpu_atom does not cover CPU 0, causing perf stat to exit 0 instead
of 22.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202053312.2695=
722-1-takano32@gmail.com?part=3D1
