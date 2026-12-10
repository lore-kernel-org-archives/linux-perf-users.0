Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796925365;
	b=plMZjWzSg2afRNI2UAW/DOAUgcAIqIdmbVvOIcvNWXvp4QS8KI8lL7gkhlZ/djyvcFbK
	 pLXiftmj/iSLYqjW1rSgs7vooxmGa00pnJF/7Nvv74OtA90YCriPs5fj3hOHNoD5Giu+m
	 +ph+vrpJb9vlHxeVMQ2CDgvZKJHNG0Sc7li0f0jaof531MKLBh7ZzDgLFF7vaJw3e716o
	 1ESY+CsXZRonmEtYcPn9sxUGzsUSRO76wLwsiHUCWtgGAFwwOvnPIKM6NAqDwrsfnlF8p
	 NQNb2cCY5N4LNf46YfB1CHyBZtrUQec4wqnPQ1XaDgjbwRN4AQGvNUAnpoKto8iaFww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796925365;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v3aXb/IK4YMer7ikIfvquAXzwDmW/Lg8JVfAZhjlHUw=;
	b=GkgZbAF6NtwlY/nW7E1LZ3R/zQjQa8J98h0aKfcbfCmQwft15LuuNXrzYHslwLqN5++Q
	 OYOGw2f0XJe3w+J2hXmZVPxb/aktxy7G0mUvM4hMP2NUz5HESGIH5W+1aourJHT2j3eXP
	 P0QCM38YSGC1/Yx7dBnxF8sRCxpDt8jHM1ahtFUrOPYbqldsEXdDqSS+MMIbKX1mT6HqT
	 f8o74CJlopIkhY7WVywEi2BY0SlRRmOtfa5yUDWpdA4QzQq5Z5tPlBmLxyKD/Z5z0m2eL
	 kJ1sDwRNdUXgCgJcOv9mIfjh21OXeezdtUF+gkWXcWLcCVxI478b7zVRyIF9FCJB6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d76LvT+f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CDB5606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d76LvT+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 373E81F0092B;
	Thu, 10 Dec 2026 17:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796925365;
	bh=v3aXb/IK4YMer7ikIfvquAXzwDmW/Lg8JVfAZhjlHUw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d76LvT+fgnFuHr2H6ywvaa0Rp43M1IH0VhfC+xVOIGDl0VwVNBf79+4+66Rh9YmZc
	 8V4UJfljXcTYnkrwO0XBeiXYjp+gKXBTONMcC8nNzJRdGBLm0ZkBQR3WmT2Y9E6Mem
	 B10fZQFiFnI1rYT3DTS2W6IzEyBWZ9Los/xoeQHg22htJJmXZNnyLafsDcITMRgR46
	 e//5JoIwiHSWsvhNZ6LYrfV1ChxPH16TMty2B8RwSoV2QkY+dR47l+iOimRsHwEirQ
	 7GF2lxLdlGcv4Kf7ILV9+NnzdbDYafGwcRmUKlo2JS2Q69wHRDmma+c7++q2plz9KB
	 dQP+Q4zIi2RKQ==
Message-ID: <sashiko-outbox-261795@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/9] perf tests data: Add build id and list tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210173949.23322-1-acme@kernel.org>
References: <20261210173949.23322-1-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 17:56:04 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4 and 6-9: no issues found.
- Patch 5 ("perf tests data: Verify buildid-list with-hits filte..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210173949.2332=
2-1-acme@kernel.org
