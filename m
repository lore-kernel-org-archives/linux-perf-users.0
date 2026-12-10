Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796882944;
	b=A257YBO1CAukQPra83QtEHLdWpD/WhKR58RFGLpFOo9yO3yW1fCA6Bmlvhw2Ab/kZHgE
	 JKc1j0C/VnZSjTVjXAiAcrtVo8ELPd/LcyogHxad1X+HyOaCC/YlrGT6I/qVNuVBwan0C
	 4USWI6Ijidj2nEGMOrm+guaHT9Tqj+KH0GqBxD5hiWdhQnLIOzv1emjapNoKkamIgfNFe
	 qFTmLIAO/++yY2CphhzHWbzKYgFhoiwhXk5kUvL5P79N+63NkhMEFF8XFhEoI0uu75MTq
	 WZH7X+fbPWfHFmdqAU/HqXEhr5GRD4ZYS35LJg7MJ3xX3KwNntmo0UXLwtemMEYsw3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ywNowoIu5lGMgk39IlWfX6SWAg4yssUadNLbTWHKRpk=;
	b=vVyvzeVd2q8hEHzK/5iqSiIfOlavPhU/PPj41meISBI8DxQChtaiPPWtzBf9OxFhUjns
	 0J9j2eTeMhF3zeGq+yOQp8F29qBc03KjO0BdIKEEUQVz47NmwM5F5235r2Xi4mvp1d1bp
	 Cf5SUgVjen61Pn36WsnhsfIhikg/6iX63EYzyG9bIjhpwnQ+ZqLoC8UCkL9COuF+iL3HC
	 R61qH8SrIciavth1ocTrZHdgTCqQMGgy/8OXEWlmHTIHEehzLJ+VdNWSnmBUIX8UBhWe7
	 lx8+O47MPBJR2M/LQlHiAdeq5SWB7Vqah1WsoShUsMrC7jHIc/6DLpZQ9ticeN98pgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI2R2ojk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8828606A31A
	for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 06:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EI2R2ojk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D161F0092B;
	Thu, 10 Dec 2026 06:09:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882944;
	bh=ywNowoIu5lGMgk39IlWfX6SWAg4yssUadNLbTWHKRpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EI2R2ojkTLCFWm6HLzJ/7gLaxFEZqjYpxfZpfSgsjxJkCpoau3887i6iWpinFHzf+
	 Ot09dt5KIzjKxKPjJ9rxKdWODTvJ4xNV8o78a6/KDyADk9vHB8xRUjTcKCUXT1KdiV
	 Q+2p8qOI7bM2Fx9g8r4XWL2mWLODlXyps4eGTX3ShAemASl42F7mB6vigrrLzfhLbO
	 ImgeLG1sFAQcJBcAA2U+GqDu53OVc0aXwWwLa76V7xiJUw2Srn2DWvCLAvyi6mvLC+
	 vjiRfejpke6FR7eotQoaBUk5378SOYtx6SZWlAMqBunTqCavDEUPNhHEmejFkxc2/X
	 dFgJ9Cd/vFEjA==
Message-ID: <sashiko-outbox-260301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] perf/core: Preserve parent lost counts in inherited
 group reads
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qing Wang" <wangqing7171@gmail.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261210055944.3521579-1-wangqing7171@gmail.com>
References: <20261209110404.GD2668564@noisy.programming.kicks-ass.net>
 <20261210055944.3521579-1-wangqing7171@gmail.com>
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
Date: Thu, 10 Dec 2026 06:09:03 +0000

> perf_read_group() first reads the parent group's lost counts, then
> reads the inherited child group's lost counts to the same slots in
> the read buffer, overwriting the parent group's values.
>=20
> __perf_output_begin() only increments the parent lost_samples count,
> and all the child lost_samples count should be 0. So fix it by the
> easier code '+=3D'.
>=20
> Selftest result, by ARM64 qemu(task-clock event):
>=20
> Version     before-fork forked  child-exit
> Base        495         0       495
> `+=3D`        496         496     496
>=20
> Fixes: 119a784c8127 ("perf/core: Add a new read format to get a number of=
 lost samples")
> Suggestions-by: Peter Zijlstra <peterz@infradead.org>
> Signed-off-by: Qing Wang <wangqing7171@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210055944.3521=
579-1-wangqing7171@gmail.com?part=3D1
