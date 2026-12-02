Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249963;
	b=lzy9mYoGbd96Dy7W9acZYfrVyPqAeTTWp+kHqCQCbdsBRfArWZbz74LFCAh46QnUnmNl
	 XPNuJJPASH21zv1GHmrg0ok6BUWM8LWzcdIt2iT6P4vVCZf7mG907BH1wiNCQG0iKzkXd
	 XTEKD3VavsHSShecbTKWzz9OuLsXsJNg3mDo2/mdCPpfkqCs4/0p6ylPfcZ1ZbJlaL5iw
	 sHJGtP9xQf7c8E+sDOe3YhWVFuV1Oaz8crDGBqsEKWRIXh4avP9Ug2c5scT+BovmN3s2b
	 tvAUSV4P9R1fsLnxGDx2tt1ph++nnN+SZzN0JHQqHH7mkN2L3RaeoG+4cnmerzMbNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249963;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=FjYqDWOeuHugJDQTws8TjH2qsQ6leH9swdJ0WyfIStI=;
	b=uWhyfJzM7a+LhGzigrxY0AdhIk8TgQQ6US9PGNDLzqt5obkQ3Wf7+72e8jidHljo8vJw
	 rFKq2OUePwRGkr9bOtplOiU0tZ86lLU6NO6JujgZEZiTsgbZBBjJm4e2E88vtilg6I9e8
	 KSyNV7p91S9hPFTKSMlpuN8bRbDleronDwbEHqlimT721vNXETZRw6UWgV6I7ORF14ODL
	 Vw0ymvfr1GBNhH7cGE6eZ4ciZM+m13hw044CDmrF+XLz8DbBQQwIytz0F6B/XI/p3PBEK
	 5ISGshHpAzQuvfmhVMdnJ7LSYR3KECV9LP3XlTaIpu/clyoc3ej3EyeOdMmMpQxdBtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmPCwRvF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34EDA606A322;
	Wed,  2 Dec 2026 22:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GmPCwRvF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0168C1F000C1;
	Wed,  2 Dec 2026 22:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796249962;
	bh=FjYqDWOeuHugJDQTws8TjH2qsQ6leH9swdJ0WyfIStI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=GmPCwRvFj/9juoZugtVJNTDFGQMrEZfkrHT40quOr+DMhMrRm0+PLQTgbapekUCLW
	 MFzZUZkqPfSN58wJMF3JBnmPLhKjk+Qrff3IwS75n7k/8WXNGcHn4L31ao4V+bFFlw
	 08vlw077qoXk93cH3WF01ZVvIFyA5bo/K0ZNbZiKTT0U/b5o0s36ATM9nGm7DdVXzb
	 +CxRFxLW/4D4JS5JMDavb+wj4L516zB6d8rWBJXPsVFbId6oaLYMQnrBfEM7SxDpmA
	 aBFsed5kzrFD7QSrOFKHp4jwA/EG7lXfVVh/LPkb3g5XmrZ4R7ms6vAF+zMEabs39E
	 edvzpRKGNU9gw==
From: Namhyung Kim <namhyung@kernel.org>
To: Arnaldo Carvalho de Melo <acme@kernel.org>, 
 Namhyung Kim <namhyung@kernel.org>
Cc: Ian Rogers <irogers@google.com>, Jiri Olsa <jolsa@kernel.org>, 
 Adrian Hunter <adrian.hunter@intel.com>, 
 James Clark <james.clark@linaro.org>, Peter Zijlstra <peterz@infradead.org>, 
 Ingo Molnar <mingo@kernel.org>, LKML <linux-kernel@vger.kernel.org>, 
 linux-perf-users@vger.kernel.org
In-Reply-To: <20261130002045.1964237-1-namhyung@kernel.org>
References: <20261130002045.1964237-1-namhyung@kernel.org>
Subject: Re: [PATCH v5 00/11] perf tools: Enhance namespace and chroot
 handling
Message-Id: <179624996039.2462376.13530667019233037827.b4-ty@b4>
Date: Wed, 02 Dec 2026 14:19:20 -0800
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sun, 29 Nov 2026 16:20:34 -0800, Namhyung Kim wrote:
> This series improves namespace and chroot handling when perf accesses
> files from /proc.  It defers reading /proc until namespace info is
> actually needed, verifies thread liveness, matching boot IDs, and
> mount namespace inodes against PID/TID recycling, and avoids entering
> target mount namespaces for host-side files such as the build-id cache.
> 
> It's assisted by LLM.
> 
> [...]

Applied to perf-tools-next, thanks!

Best regards
Namhyung


