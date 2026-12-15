Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797370981;
	b=wFwhB0yQQVAMx/1yh+K0UZZzoTSQeHmF9lCDc929rSaawnh2Dso6F0bmbvJTUu8Y+D3S
	 nv0in5eGySfRLQFWzvxUo5ynxot+wnPpEb8/l5mFF9p/n7EOoTrX6LbEyd4VKNPz3sonH
	 xM2yZWFTmYHVI9DtGTmBbednv6jgAb3TGT/kbA+yHHrOfIKy2LU56gSN4nO/pyv0XujZZ
	 MN1VY4yIG40Y7+RFK8IxQRzpOBELcM/CH+3KWvEmmf1P4bnS0jU0r30zXseAYswQsxhwy
	 9mnaaSMtelPQIOSq3rbf8c/blZBfuvd8VG8TUWrPRsN5LvZLNrYVefiwSKbMADC0odA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370981;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EXt6AX3+/zua3FYtI5KIn5LsohL75W1ZMFlM6leL018=;
	b=ZyBjf/i/x+wLem7rkLB2pC14sg2U3S6yM7NrMAYWZKHjIk2x1bOFM5ERm48SMoYPwI5O
	 4YXZewTJcn5uPMY2wFpxQlTQJxaSWpJxvy0mpJsVnQ7muCXoUF1OXBof9xvU5hy9MXmiH
	 oCu3ADioS+Swug2WZoI6f+YjLkt2fytm+dO+hE6Jbx/L0hhaVsjnrwWADE9zXgN8FQ0aj
	 z7FqE+5QF+da83uLEbqsbmGLL9Fn6xv5L5Nvmq+YRBJXx7YvA4ylaTqatDh7HRbjOK5Cm
	 lvf+qXX3+XxLj8kVk5jKbwZAc9tXFjmwdof4aO7wimTS/8uFedz2KRmqfwps0/vCz8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dneYjfy6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 829C5606A31D
	for <linux-perf-users@vger.kernel.org>; Tue, 15 Dec 2026 21:43:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dneYjfy6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2DB1F01564;
	Tue, 15 Dec 2026 21:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797370981;
	bh=EXt6AX3+/zua3FYtI5KIn5LsohL75W1ZMFlM6leL018=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dneYjfy6s3Fv7ZdS+8CV8EtdBf5ejLuIaYe3XwTxX/F7NYS83ASvlaxeT3+S9r1sl
	 etIvpcASTjrzcpqFp3Ly1xnrR3UQN1OSxhrI+O/EzipJPp7l797R3Mb7V3T6bEBl3+
	 cmwrbkd5HhdE3bKASKkJW9I4COid3otmWplxXi6qqjKGYcGNaADrVniABatILDvVMs
	 7LiPChQk3yJQl9tVn17UOYP9n7atId8sBHra4KqWbtUPMFa0jjUCR1lCp9upmiauqS
	 LepLl0QbpAC2XQKPpUpaXl0MLlm5zC+5iEApGd4JOAtV8OKD6BZX5c4RnUbRLSK9S2
	 kbrEToStdnXfQ==
Message-ID: <sashiko-outbox-271488@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/11] perf vendor events intel: Update diamondrapids
 events to 1.03 and add metrics v1.0
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
References: <cover.1797367001.git.irogers@google.com>
 <8c98118864f162d6f24a0a99d88541ba0f7e5006.1797367001.git.irogers@google.com>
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
Date: Tue, 15 Dec 2026 21:43:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] perf: diamondrapids UNC_SNCU_MSG_RCV.VCR_WR UMask 0x100
  exceeds 8-bit format
--

commit b4f1d4e2e50b5fac6f6903bf480cb2fc87bed3dc
Author: Ian Rogers <irogers@google.com>

perf vendor events intel: Update diamondrapids events to 1.03 and add metri=
cs v1.0

This commit updates the Intel Diamond Rapids PMU event tables to v1.03,
adding uncore events and counter definitions across several PMUs as well
as v1.0 platform metrics.

> diff --git a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-intercon=
nect.json b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnec=
t.json
> index b5723a69725a9..31601565a120b 100644
> --- a/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.js=
on
> +++ b/tools/perf/pmu-events/arch/x86/diamondrapids/uncore-interconnect.js=
on

[ ... ]

> @@ -117,6 +932,125 @@

[ ... ]

> +    {
> +        "BriefDescription": "Message received by SNCU: VCR writes",
> +        "Counter": "0,1,2,3",
> +        "EventCode": "0x02",
> +        "EventName": "UNC_SNCU_MSG_RCV.VCR_WR",
> +        "Experimental": "1",
> +        "PerPkg": "1",
> +        "PublicDescription": "UNC_SNCU_MSG_RCV.VCR_WR",
> +        "UMask": "0x100",
> +        "Unit": "SNCU"
> +    },

[Severity: Medium]
Can perf parse or program UNC_SNCU_MSG_RCV.VCR_WR with a 9-bit UMask of
0x100?

dmr_uncore_sncu in arch/x86/events/intel/uncore_snbep.c leaves
.format_group unset and .event_mask_ext at 0, so uncore_sncu inherits
generic_uncore_format_group where umask is config:8-15 (max 0xff).

When perf parses this event, pmu_config_term() rejects umask=3D0x100 with
-EINVAL (or silently truncates bit 8 to 0x00 when err is NULL).  Even if
bit 8 were encoded in the upper config bits, uncore_pmu_event_init()
would mask it out while event_mask_ext is 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797367001.gi=
t.irogers@google.com?part=3D5
