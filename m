Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764107;
	b=p6FXCoUwBgZ2bHNEPY78IjR8n4kfkk7plMOCOwoS1+FKc0nVfCLoHpp8RtMfrxEvG6Bv
	 TQZrPU+JBXUIyFNmzRODtO82+/B4hzIz1/PF0jir1yFDsjb/bLy3X348HrRpf2amGbxEs
	 affE9lI58entM4NUgqSLZ3PKlYlRilXKgbIEaT7AGS5059irccUnKp82KZczUFk2dC+xv
	 24UUobQnwlESEM3ZKvokP/kTuexlaa6/nAmmrnbz2emV7ya4QN1+PLCJhge3hoJvlNyxF
	 I/kCFrn+cqMOsHDi/DbKqjZ34T3PmGP67nFkgyf5u+/ZuqxaPqsaqzpVLfcTEP2cwWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764107;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eMznOar0+qD+r98HUKYU0uAg077cA7ox0OMNH+vmf10=;
	b=PsTsVPtVU9I/wMGrdH5OAQkpZTu1lrkc0SSxAn5T3nqL1LWjTMFuoR5yvWeSulQjGL4M
	 1PehxDXZpO2CUgt4EgBpWkKwQKxy1vmhQYihoNZ1o9mwQesxsZF1c1zuSawAP//YIgruO
	 LblDckG3MwYoVBceT0ZXxCuIQ37sv9JO70YgidlaYFQpo4ousEk3XjUsqYsWhW/cfc5j5
	 L0P3SvEkTo7oofcR9n3A1bv9mvo4pC5SinxUBH63RlEc5aJbOpo6mNwO+LTOdmLq9aMWS
	 CWviGMLR3qL+8Z8V5gDag4V10a/Jx130CANG0YxMiSu2fxjuVM4X4e7bQoNUKX+0qrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Zxn8/sMM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953B8606A31D
	for <linux-perf-users@vger.kernel.org>; Tue,  8 Dec 2026 21:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zxn8/sMM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0C21F0092B;
	Tue,  8 Dec 2026 21:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764107;
	bh=eMznOar0+qD+r98HUKYU0uAg077cA7ox0OMNH+vmf10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zxn8/sMMl21dmHqMox3lq8RU5ahBXM69nL8/BiZpK4MU9Xk/gEYFX2iFJkXaEt6ww
	 V7psZvVEriDrYKQlvduXNLzMyyq0y00wDG5Qi//IFTrITSRZZIatmahOJrxuKXcLTP
	 i+kUuDIL0KfyB4fSjldN9lj25uJNQxG5ReQccYz8szbL6x4G5mkTnU+E+/tF9hB3xC
	 Z1UYhgg7kR9DD++9bmrD9bl6peA68L7I5LoQUvD07RIMaqsVeZi9LZkQReqmP8gfQa
	 Z9Olkjen62xUvdfriWp0FWNgxUKRngAKu4KKoU+OYjSXGx1RihHA74DwWLkHx5ZNIP
	 /TztVw+EtBkSw==
Message-ID: <sashiko-outbox-257477@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 00/11] perf build: Avoid pmu-events copies and
 improve build parallelism
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Rogers" <irogers@google.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261208204900.2063768-1-irogers@google.com>
References: <20261208204900.2063768-1-irogers@google.com>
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
Date: Tue, 08 Dec 2026 21:08:26 +0000

Sashiko has reviewed this 11-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208204900.2063=
768-1-irogers@google.com
