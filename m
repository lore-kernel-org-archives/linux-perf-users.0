Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938329;
	b=EbmlMmBwi71+S06SdC/+LsqtaUxKeC6604k9tbB+nGKwUJM81YIVi9X3QxEmACq5kw7u
	 Xt0OPff3pMN40rM2QkF5QGhfTCToVoJ5ITibOA5YNLHAsVDDlOf+C4nEgf64D6Sq0EjN0
	 xGYgH0Eyq+e2VVYq4CEZ91NjW9XBNPleuvArCTg/6bc6ZYn3CvsXaaI2wI/gMkRfAbVSN
	 SsV5bVAay5iqXmD0yeTpLNOwzjxbAV2hyQUsnzzH4wdHnccea7eaClGLAnFqEeXtOFI+V
	 DZy2+xAi8h/Qh9IdDBAF3Iykz8IAOpx5FV/ga2ZMt9B7ME7FX7lD00pJ6tzXz83C1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YIc3U+J7Uc5Fl028OKtR6/94cerVCPp/fR2nWn0iIBM=;
	b=lmRpaTo30LQ6w0cmjTCxwaJ47IBzlOoMlO1+scPFX7MmFUUvP6jOgyk1o5wEuNwJSy+k
	 QoZGb1CQYxjAAlBbsB8KuGIUzUkTfKhiLfZlr41KfR6uNj+bd40X1E7SGzOou7v7SNX/v
	 MmB6hwyqc88ZmKSatiG93R/3itLdWzPQTCmtaLqt1I4DTBTI4bGReNq6BNEEC3K9X6Ew4
	 W+YNbnTuXu2KenxxPS3GXo1FGbdrgkCFysrL/p97JuIKfyGxhAIS/DeNBa2Miz3xgoSV2
	 i5+QBn+tVblY4Z5L0AvFhXERHzTJcww0Z2GZJqOaZRgaMWD8lFDWgDfof8NMFCL4kQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbVRng24;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F6A606A327
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 21:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbVRng24
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983931F00A07;
	Thu, 10 Dec 2026 21:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938329;
	bh=YIc3U+J7Uc5Fl028OKtR6/94cerVCPp/fR2nWn0iIBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kbVRng24s0hQ7OS9ecI0B1O4dbjh0K/n+8+RQ5rjWO/7SmrkBf4XEKu+amCVHHTLI
	 htPQqSkJ5QwWZFRSuVroUjtYCRYk91VXcAt36BUwUH5fFuK6RuQ1pxxzxAaevliSXD
	 /01tOKCyaoiKzVhQreh5sqkfu1enNbl0EQm4liyHbyLTWPz7khxggBRRsqniv95MMM
	 aw7at/0fj9mm2W3/etbK8daUbCNkRz8Iljz/g42sDpHtNh/bR9rzhIQi+RwnfOjNu2
	 phDeokz6wS6Ucu2Ad0P4E08oSRE0yn/jj2Nz6OaoPz2z/MiatwRXA1prwtiwU//J+o
	 2kcQU2vD/PxBQ==
Message-ID: <sashiko-outbox-262101@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/9] perf tests data: Add build id and list tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210211948.40826-1-acme@kernel.org>
References: <20261210211948.40826-1-acme@kernel.org>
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
Date: Thu, 10 Dec 2026 21:32:09 +0000

Sashiko has reviewed this 9-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210211948.4082=
6-1-acme@kernel.org
