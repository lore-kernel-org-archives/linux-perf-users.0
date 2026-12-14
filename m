Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209341;
	b=KKTEWwmN5ZoyexN9JCCPECkqwkH+R6CtjmsrRzhr9xX8W4kepw1DicMRY2g213g6aq7f
	 kX4+DZBbIrGq2R0G8IJ0pz90GvrWFXl3yy+2dstGSl9Vtvdgd+wMf0uOP3v97EmZ11WTy
	 dPDQh/eRiH1aw1NMJrzqTVwZuEpz98u879MbLkVW4NSCeheuyETb0jF8aPEiVbEguW6k6
	 zzpuOzb5kaZ2bPZ7RdTt/6EfvIormzacpzG+pxehqGhhpALfLXFE21IXzbFZniRxNaC2r
	 5RZHXPtEJZFwfcWM15FKGBJdYHB2RycnGHfK0+qiVPr6nLuXKnnbzBIyjz1QhHuJ2WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209341;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NPGDQV1QGJcbLeySgaME5UInKSFQrzWMNFTY91SrR9Y=;
	b=S1OdyOG3HRwOuISqAcfSGOJw9kXpckeuilgWzZh5dCe+a2waSGBfzFDIkrB+5HTu5rAW
	 LoFMhg6kja+lEd7HKXvHSgpoRxkBo50htqL0IJp3+iFH9slutR/zF5Y9i2N9cV35mGBDu
	 eEF+fUlZ/uv69Y2G9cvmc6Ona5qMSgsrAGxJI9WwpTZa31F9Vj9PH29eW0uz8u6XzVp/H
	 e+9AoVez6tjo6RUuOY0uSi1euQO7psRxl+KS810As//ShPB4J3vSvXoGGhkJLMQG4Y3hq
	 VGJpMjL28rHZ3Ukptkl4eGQW+f9RH5RZq0EIojlIYA4wH6PguI50Hc1IbIXgr7t5Img==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VdkqWu/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8357606A31D
	for <linux-perf-users@vger.kernel.org>; Mon, 14 Dec 2026 00:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VdkqWu/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3771D1F01563;
	Mon, 14 Dec 2026 00:49:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209341;
	bh=NPGDQV1QGJcbLeySgaME5UInKSFQrzWMNFTY91SrR9Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VdkqWu/GJqsZUkMT/vUVfbBBMwHEWdsvpYAd22nYSzzf7fOPxhIHiy5P4U3uQO9GO
	 u3+J4nHJpLhBe1sAE5du41LrBQ6QpnWDA8ft/13G5auqHhG+Xk84KloGTkH8l+jAjw
	 CjxT4K7Cgl266LnUkBAJim1UmqcpZj2fbVwtsd0Xrd7073tHv0EzUfLjJBnmPDMELR
	 RTpvOPwQZhTT/EPyuhlKJicDLJLy+LSOyqPj52Dx+j/yyHAyY8xTFVpjkKefryQC5h
	 jRZkbwuwnDmOqg+DvnYULM8dU5IPw0PDg0et9zpCv3uxxcHyIgjtEvvsaiRS4mzk2z
	 ckUBARoS+CvGQ==
Message-ID: <sashiko-outbox-267540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] perf annotate: Data type resolution  fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261214003305.17578-1-acme@kernel.org>
References: <20261214003305.17578-1-acme@kernel.org>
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
Date: Mon, 14 Dec 2026 00:49:00 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 2-5: no issues found.
- Patch 1 ("perf annotate-data: Split three operand x86 instruct..."): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214003305.1757=
8-1-acme@kernel.org
