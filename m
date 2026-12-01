Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158310;
	b=cqbcwXV2sqTo3rfBduQqjkU+dbye7cYkXxv9v7xeSpMe+OMU3WD0LJ+Swr+n1rp7oZup
	 jQdf6JCU5L8m1id3IEmHy4LjLGxOBUqVBu4SsbBStwRxLfPDwMpk4fExHr2/QXxXU1K/j
	 iflCkICLq51P0aowV2lvfS1ht4J3tY6//qv5QbAMb/tQVlaI/iKmGbTugLMU5KztzuVTO
	 9n+vOXhHpp1QP74QBzl/POZgkg6TRS2VMr8PHFuw8101uKFIFNHkt2MKeVttTe32Q8ewI
	 CKh1tuzVYFzzBdG7F3PKt0nS79lF1zud/JegIz10I4TUkmhyiIjdZrGp4HRAyYIpsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ZrB/Y6wUVyJTSP9vQgd7oPXQuD9DyPQBIn9wVf0VqJc=;
	b=p44DKpvRXE4Q4c7J3KANe6D6wHUsDvYi6caIcqu8bdyYEDIdoGbbocrG153vWOlK9zBU
	 x2qBL6Jh2CLUQ9+ecp7ShNGu3zLzGWrgPZ3IFYloUtR5KwG1F3H9UrYNnIHPNXKxDirm6
	 wvzbY3+KE4KEs5rmmoJ4sZzyjHZ0dACSIJnGEiRW5ymbY325rVu5j5fULF2Eyvi1iriHa
	 jexnGNDGGuBOjTy0/sjnmBvsqX8ZYqyIwskBmkwMva6EGIq+1ZDbXbrye0tpOwMe0FjpN
	 Xg7w5/IEO7hiw7sw5HfxF+8Z7CPch81EL2vcbHnwDdtXbXZO/I5wp4S5sR9qbf9+UAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCAstEqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D5606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 20:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aCAstEqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF691F00897;
	Tue,  1 Dec 2026 20:51:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158309;
	bh=ZrB/Y6wUVyJTSP9vQgd7oPXQuD9DyPQBIn9wVf0VqJc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aCAstEqcWO+R/GA6GExOxxflIc5pH5EV2Ok7lRGsNwCzFG4uEGeJnmNToJL9K2rst
	 K7pewBHzjQfJ0wbDkwy9Ihqcj0qIAyC8SWJSCUjiyeQM4ZMd2MBqdD5PLNuJMmo+hn
	 Z5ozZUWXGu/NGNoIcnVEvrg8CUm6mEe2lRlLrKaOUwUKZwVC0o3Bytv8saJzdsllXT
	 tL0aectNr+uHHWTxjI1bgHvqIxAObQApASveVLYM2DupJ7usK/Rb6gvOJY27OXP8/j
	 Hnk4NE1r1MqNu7dJJ+MnENwuHzHCN1c6oPA6DdURS1Z041RqPVB5pyrYS9hrKxdvTj
	 NczT4Zwzo8W7g==
Message-ID: <sashiko-outbox-244250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] KVM: arm64: Fixes for guest-only PMU event
 overflows on Apple Silicon
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Upton" <oupton@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261201204502.1813335-1-oupton@kernel.org>
References: <20261201204502.1813335-1-oupton@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 20:51:49 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 4-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201204502.1813=
335-1-oupton@kernel.org
