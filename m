Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482462;
	b=bP0qaPqzr7J7g60pWoLEQoPUd+crAnZhJXDoyy8dAYjAgE/WbbYFZbD0ZduKHBIXMpUh
	 RlL0GSk4uF5KAoWwfjLyN88qujJ208B+VPyiqiq1XWa8w4j3f/yAuQhnujd4lZyuLDah8
	 lVs02UlHovI3KqzSULUUv3XF6n3MXy5WguDlMYqE0QwRPURN0iZ1rJ6tT8azGtueKU+q9
	 XJRtzDGxA3FXe83jyWggtd2kWgHs1v2apFSSqbY6sNUTKs3xT9WU/PTf7v/zOJRfRV8a9
	 csUdUdH82HbzmRpA4UKsdCygROVyE9aMpdPlQFcEPrYV23nhjnRrhUt50jX0wZ2kTmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482462;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=64mg6W/6DhpxiFwZXm8n9YBCCN5VplUdvlslYVc/vZY=;
	b=kGP+B5sqLTQRdvMo+efiQnboh6RtZgrHKU9vmGgmChWjNeFne5n7aC/qxrnRmIhduYTd
	 YsytGfIDpeOgj3b739u47GJez6Q0+nDcNNL9wAzZgnvInxi+iBBovA9RsVGBdDb8lbaBd
	 jVI13qm+Et1bq5VVrF4iPuRtm9QS5ZFHGvFIKykzLSDvh9L7bxCrrE8eg9SPyjIkoq8j7
	 SD6WIuyKSz66h4QoaOkRvOg0WLYmxl2wwE7G7fIiksxmfY1h4zZ9OMuI8sHpVZbSYmXem
	 tKaXzTRch/EaTuqeKtOUP0UzhRpoIMIECFhfQBbXdaMWzn7Niwy4BTp5Cq92xcsf/SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ngEa8f/5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E46606A322
	for <linux-perf-users@vger.kernel.org>; Thu, 17 Dec 2026 04:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ngEa8f/5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12B61F01564;
	Thu, 17 Dec 2026 04:41:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797482462;
	bh=64mg6W/6DhpxiFwZXm8n9YBCCN5VplUdvlslYVc/vZY=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ngEa8f/5rV3KiE3oye0ynT+prbgCXnPX1s+kaEKVF3GfpU1g53DQA5HFwpawK8Pjw
	 /TIwRqkvAzZLzxEIDaPDMlYNzW59HgOAMVzGoGItGIOcXEr6eQE9x8KQV/UNPOWKQs
	 TP+c5X43QrLrETiPWNhb/ITqNJXX2/K/ZbzB1zYPhL/52TRwtamjD6UIvZKgRuZxNX
	 4bpP7ocm5ZZWLbT2T/j1kSYwTLpwRNVZGLjgEAY8SUJGGAF+zqsDYBG2ICOaZE2pmy
	 EEE88gawWKfkXvavIEvQNX7tosd8nruGkTy7ITlDtgL4Z2MwQrrj8/MyODwlMHL/sS
	 ywriUrpzi0Gsg==
Message-ID: <sashiko-outbox-274474@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] perf: Unmap rotated output files after build-ID
 scanning
Reply-To: sashiko-reviews@lists.linux.dev
To: dong.hd <sakamotopika@gmail.com>, linux-perf-users@vger.kernel.org
In-Reply-To: <20261217042818.923959-1-sakamotopika@gmail.com>
References: <20261217042818.923959-1-sakamotopika@gmail.com>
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
Date: Thu, 17 Dec 2026 04:41:02 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("perf s390-cpumsf: Drop queued AUX buffers after each..."): 2
  potential issues (1 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217042818.9239=
59-1-sakamotopika@gmail.com
