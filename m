Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796923219;
	b=q1IDU41FyNVV/4ryhVIG0yOoO4CTtIYAAImFvq6ZRskm9/52DDaYE5IbkIZ6augn4aMP
	 IxjQry/0KAVp+kFC2mtAKoCXF0HGTGWZBdzvnXkBSbKMYJARsEg7xbTuZ4HcosUup7ruX
	 Yc8zLpNRja5DIltsciYhQXWHcOHPCphyVW+uhWLhPepPBFeR37uiGSaJWK8fTG/gemqAt
	 I5o+BnOnD79x7t583RLW0NRvbcRqH0KtdUrVwrxqoiOuXjhLSgzJTJ8d50KQrDTVdtjlm
	 Q5dFgAU+4CQ3j18zpmql+qkskMr4iHdGb6P/AqoUYMKw6ELx1bw/gee+DOMAVB/9MMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796923219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4JCYjOrMAnJ0UPNx1kQRtUk4ytY3qnPSX+fJnvt+QPI=;
	b=FDt11NTkoxsmWfXDVuu6yWMDcrvbEeiPGIRtyHgQLHsrJMtnCkKYGSOYkEwrlnJFfSOu
	 +gg/2kL+tlGFJCQmTqhxHp9F7+dOXvf0lauRg/ZJwH9kKNVbxaj84NRAQHSVQ0pBUDiGC
	 upICQSm5o2b2ko/kJRK0eU4S8ptP+a3zXHk3NDnb8R2QCkdX47k8UMcoRaLu0C0O7k8bh
	 I+7Xt/TzPLFhrkZ1bHBy0s5/K+Z/ixaXo6uDUsp9CYuR4mKkG+yfygM1sGZkC+cEeMu+m
	 iXP2s49TlmUUbswMYpBOtQwnLjxiVnDuc7DYy1F+dhMQPMkGcO4ariDKHxuWaOIg7xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4ASKi8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD33606A334
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 17:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4ASKi8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 898471F0092B;
	Thu, 10 Dec 2026 17:20:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796923218;
	bh=4JCYjOrMAnJ0UPNx1kQRtUk4ytY3qnPSX+fJnvt+QPI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O4ASKi8QFxFkBxDh3P+W9ju3l3q49Msn33qr0QwD+/WkCI92bisa57P0k1kCLDWgS
	 33HADZkFRMY0YfaZsb4/IyLn0qFfZJ3mZQaJgpKC1vcO4hEEDKxzCqbUiIVqBd7Cxo
	 CYqXaYw19JS6MeS5GYuEF1YtwVSqPJ0vbPqeyfaA1RN9BP8KQOWFfLVaQmCDbcCVx7
	 PeMOXW3z1efBPsbLxE/LZdIsD15Uw2EiTKKXPBlXu+qZlrAEjtmTUEV++HG++dmCAe
	 xEP8banxg83UBRxPfI/8uEMiV7oM2AffZSzA3bXvdD1cZaPF64Cs8GDoiD22CmFTQ8
	 qjaxVEZJxxnEw==
Message-ID: <sashiko-outbox-261730@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] perf tests data: Add build id and list tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210170449.13260-1-acme@kernel.org>
References: <20261210170449.13260-1-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 17:20:18 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4 and 6-8: no issues found.
- Patch 5 ("perf tests data: Verify buildid-list with-hits filte..."): 1
  potential issue (1 Medium)
- Patch 9 ("perf tests: Check perf list options"): 1 potential issue (1
  Medium)

Detailed reviews have been sent as separate replies to patches 5 and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210170449.1326=
0-1-acme@kernel.org
