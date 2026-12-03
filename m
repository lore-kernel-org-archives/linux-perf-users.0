Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299614;
	b=0mgsEGQ0oSbQlD7q5QffJiXyM7whphSyqwI9sOImjZRQtHsBAIRnsO+eATO2cO23lx01
	 wNEKzDcKGeGT8lhPlRMb0p8k2XnA0YJSObPtuAwuE1t4KtARZA7udZRz7ShFEvR7k3TcJ
	 Rvt+GbUqod+Mmb6O3ny/8k7+ORI8dTsYodBH8FqleIpA7goTmfdbIzJ04HNHHzCnJU065
	 G8to2X/dtgIZkeNlHz/AoVv+wz1kLmYTyjFNtAZ0mssRT+/pen3r6R7LTxOWNLm6kDuF8
	 pUD7qiUbabPuSWjlX7917yP1Bdlg/Dan7zIXEBC4obRX7pa0/3vBzVSQ2G22mFVpqpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uCanEs+eTvNbdBdctzbfgHcb3Gug4mD4XE7jLrvEjcQ=;
	b=E1/FVVq9o4ko5mAqvKWLAKprVmpiH8hSBAK1pA42nTjHk2asjmyBdYuDwnl2aQHNxWTg
	 sVtUWi3Xm1FDvSUADzluFuVdo75TIkSIYZwgumPq4HrZBANpNPmvyEQMADX0GtOE03K11
	 6wrO9CxhZFpnP+jomXWxbmhBJteBvzKfNh5VbKpuIgMWJ3xrsnYQembS62peKQTVTN72z
	 ozRMn58ctMZseEVE+8v8P7dMz2JnFoiohMS7ef1NsmvJFvLekaxzEeeEHg4NIE+CQVh2u
	 e97Pj3PAUWPOXuYELhMP7oIKxoHzuXx4mt9O0Mo2G/V7sT8KV0WnGC+jGa4+JWbxrpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCR0ZepB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08CCC606A334
	for <linux-perf-users@vger.kernel.org>; Thu,  3 Dec 2026 12:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LCR0ZepB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6DAC1F000C1;
	Thu,  3 Dec 2026 12:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796299613;
	bh=uCanEs+eTvNbdBdctzbfgHcb3Gug4mD4XE7jLrvEjcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LCR0ZepBxtkwaw63fO5V96MYkRd6Mr6hI0Pcc0O0uFS6n2kN+Bxcl0J+H9AeKIk5B
	 y34rwfDhCVP3jcbPdvpEUVY9QPiz3V5AqhKrGG0PZKRQVPBI/KGsPqE8b6mxLNpSuk
	 WqUrAFbXN9EjVc6J8rn3FY7VPLYWVMBNy8rGhH66Qen11VsyIWxBBzwuduBK5l3nMQ
	 nkDsNV9lqYduPouzCbedgu4+8606wi4I8VwDCMrpE25PkogoIiaB7JzyMeW6IySgGN
	 CnctMyV578Z1MabYfgspX/Y9DX2SIqY4nZZWbnYxNwsyhg/pIW+J7siaRrPGL1j8p4
	 jLVn1CzSC7JpQ==
Message-ID: <sashiko-outbox-247696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] perf/x86: Handle overflows of counters stopped
 by a throttle
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oancea Catalin" <john3@mailbox.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261203113922.77972-1-john3@mailbox.org>
References: <20261203113922.77972-1-john3@mailbox.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 12:06:53 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("perf/core: Do not account overflows of a throttled e..."): 2
  potential issues (2 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203113922.7797=
2-1-john3@mailbox.org
