Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572953;
	b=zTWZcZvT9aTye6ytj9XmXuFXnzRTBsv0Xsr7EH1+71VHV8/PUdZB90KHrJjQe+HxdIzB
	 zYMUdZZOPPfGNNx7Oki813YCWWAsIVnYqELHgXaYdigrO167hqL5k4cOLP9UtLnDHjBSd
	 CMhgXbWzp3igf9r2W9285RfZQ6ImQUX2OAEV8Dam8lZ3wlWY9YHdN3Gd0lkj82IY/oxmn
	 f4tGHY5TidqVTZrjUJAjnVeE6Ktk71LuhMUugxc+UX/syNW81x4Ypgdzf3g+kSTshAddF
	 ZQNSZW4Jw2eMqcR8Rciw5MYpZarTSlgCV5dAaGjcmXMtiez7UrAXU0jwvzwXFq2n90g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572953;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JSoKJJ/d4pR7IvMx2u8bjWrGlFQMIVObgvxInLC2Q8c=;
	b=ujrUoPXnMj5XkmcboKyIe/uMsmr3iq6wb6Ul9w8/RTwV2QvcYE/asktAw0PM4iI86EVE
	 2f1P4aCmzYKYrUCb0OnhchZp9gxzDn2AUYzsoZkT2DHxe65kCFMZGbhr1LIhsbirszBcz
	 zGPP7sdUV3e7oPUdJqXU+L88CR+305x0tjCJ9xFv5u0ByTbWzpDAJTfolFQ+k2Q9swOPL
	 DU8kk6HU5HCBxX837JPDnTieONbQAY+O8/6KTXdiXILn2z1x09W4i2HB4y6mDfrHjD0ug
	 mVj+yueeWdrq8KGtZpyviyQ0txFmEGzCMQ7pRr35ebJ/gSz9jFzGVzhVFamYvft3BQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyRvsdn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28027606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 18 Dec 2026 05:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hyRvsdn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A42621F000D9;
	Fri, 18 Dec 2026 05:49:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797572952;
	bh=JSoKJJ/d4pR7IvMx2u8bjWrGlFQMIVObgvxInLC2Q8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hyRvsdn3TfLvGBOmHW7ddaQk41IWl0XEYSs8JpjoYFdk3g/UeAXG2Lx8HBwoPFtmM
	 H1aQxh5+1tw6o4hEW/fHAHpqVYTGWVYgnZDOocZ9ylz9nyjgC6lG8lfLjKYaBxKibi
	 ZCuBnQ+Ic5jQioLT9sdk3uOb7tWoStGJZewXeTM7SntF/Rl0HlK0OQvdVDVtV5zLtA
	 yrEYJ2gLfXITo9sjjsgdG4rQBhLDesk7e8ZtguUz6WnY7vRMgb57x7XVtOztQwhmdu
	 tToMCDGQtR0Y4bRaPjCiRt0hTjBV8uVqQATbA2b9dB4ZiC8Wf5VyS3cACi3LK/l0kG
	 /lUfGz7rlSxPQ==
Message-ID: <sashiko-outbox-276787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] perf: nvidia: Reject invalid CMEM event config bits
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiangtian Feng" <jiangtianfeng@linux.alibaba.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261218054254.386426-1-jiangtianfeng@linux.alibaba.com>
References: <20261218054254.386426-1-jiangtianfeng@linux.alibaba.com>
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
Date: Fri, 18 Dec 2026 05:49:12 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] perf: nvidia: missing Signed-off-by trailer in commit message
--

commit b15d14a8fbcdff954dc4f1200d875213cb6a3458
Author: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

> perf: nvidia: Reject invalid CMEM event config bits
>
> The CMEM event helper masks config to its low two bits before checking
> the event type. event_init consequently accepts arbitrary upper config
> bits and silently aliases them to a valid event; for example, 0x6 is
> accepted as event 0x2.
>
> Validate the raw config against CMEM_LAT_NUM_EVENTS before using the
> masked value. This rejects both reserved low-bit values and every upper
> bit, matching the sole config:0-1 event format exposed by the driver.
>
> Qoder, an AI coding assistant, helped develop this candidate and draft
> the description. Build and source-model checks are not runtime or
> hardware validation.
>
> Fixes: 429b7638b2df ("perf: add NVIDIA Tegra410 CPU Memory Latency PMU")

[Severity: High]
This commit is missing a Signed-off-by trailer.  Every kernel patch must
include a valid Signed-off-by line certifying compliance with the
Developer Certificate of Origin before it can be merged.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218054254.3864=
26-1-jiangtianfeng@linux.alibaba.com?part=3D1
