Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544404;
	b=IXfb/l9JeJp1B2GZrpPCtkSMVHQN/zjLtVT5rLR6/m0myhsNPztk0NfH+JG7bKQglUFH
	 KmYWnB/yBzu0ZUe8md1DcY5anz5NFLoJh+HNZcPKhjzWHJyoCn9Ygw/EYk9TbSgVJz0GM
	 2NCBeb1+GZ1Fnlz6Z0uHXOrOjltesll5S6HFVkwVvXbZbSX51oEo8NE4G7ebMAI9pbpXE
	 uI2HWUhDII+XHWJQd7u8pXBUjoO6R9ofj8YZWaR9uqtVggCxzvFBxr/TzKzfM5RUs9MJg
	 ldn3e+4cnkoPwPHSY/If5FvmTKF7RVoF0xdkr44znGma9jt0Fy91PL/mbSEvmMByytQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544404;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FDUaZTN3K8RpMNUOV11TDn05AMtyWyDZQvtl5w0kTU4=;
	b=DuXGoG4Uxdg6d08M+HS6li1FvbSu/OwQTUSYp9147u2W+yBEvVjWDsbFEZ7x+YnWO9aG
	 tmL9wTJ0WROtAboyjY7dk+RRjOjiBmXE3xceSNskSmJmPTO3Y1iO+E174QshPMQwkH8A6
	 zXW2xh7SeEaG+FhTPfS9GXWSe+dGToB+vENCZ9R0O17bmG1DDonGTbiA95ZZN34cWK2Vr
	 nOadmHpzUCjw1lqKfcr/sJHnCHx/UVnk//iPdSLTzucrg7N77Xnqirz0fWz1tPMA9zLKk
	 9PlVpqBOt4bFAuOW+0HJTAcggAN97BLqcQ93UAxukwHRqJl2XLkPNMNpT8ZnSzMgKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOIOpAxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B5F606A31F
	for <linux-perf-users@vger.kernel.org>; Tue, 29 Dec 2026 11:40:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOIOpAxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E27D51F000DA;
	Tue, 29 Dec 2026 11:40:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544404;
	bh=FDUaZTN3K8RpMNUOV11TDn05AMtyWyDZQvtl5w0kTU4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JOIOpAxuJ2wYoGHQonYjODKTJeaBy5lsFS8pJ6zNViaLNGZ15F59fMRj2tBvtl8cd
	 oCjC4R41TZNSttMVi6HgE2mv7noSlgfkuL4F8Sh9M3rN4dkVhtOiVYRCygdyou68nG
	 sa6LegIcU0kutNjsSf+PjJEMmJJDFjbJx9Xm4Ia1Vt9JGOAxZ/kCTWFxIILtTjmR9w
	 waBSwB/qvIQLbMjvLDuD/k77SefHMraUxvRhFCUUdCs24rFn5L5/QIC62X+PWJdqnq
	 GhPoWa4Y6X0rZTNEK3aEU262ovzuuGy/nJSDgR95qg/hJ4sFE22m7mL29pcXkdCxGF
	 dg8GmWjuohPaw==
Message-ID: <sashiko-outbox-291429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] KVM: arm64: PMU: Reuse the perf event across guest
 counter writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Evangelos Petrongonas" <epetron@amazon.de>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261229111841.1900768-1-epetron@amazon.de>
References: <20261229111841.1900768-1-epetron@amazon.de>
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
Date: Tue, 29 Dec 2026 11:40:03 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1-5: no issues found.
- Patch 6 ("KVM: arm64: selftests: Test PMU counter restarts in..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229111841.1900=
768-1-epetron@amazon.de
