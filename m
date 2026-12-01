Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135516;
	b=2emfG2CgJip9d/ffbpu4qbBC3hDqtK6yS2xzWnz+p2j7QhAnKmuVNjRLVTfuj56+ioo8
	 6SowQ/gWLpt5GQyNL6rKTMF9xeVkU6Nj9FljOwA2WmRxNYOCo0Kj7856zRCfLtLvNlCuM
	 QvhnysrLmF5lJ5SBSBfiIS7ON9tx5QlvOquLSB9u5nrDdeaRl0P4g4iGeqV2O3OIZ5soe
	 ITSFrUqOYD4JZvO3sOjWzu2vbdmzHoMQaT03p2Li5hRggFS99r03fr2AQ6YI36ssRIH+N
	 S3vJckxncpgAFKBIN+GhKLuW+R7w7PlKmWVzH6Zy6bcgAs13KKnfPUEs3WOzu4ecOCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=E0ETFjnSl5h4bvvP9KfKEatDTxPxxRGalht2DsQK22E=;
	b=0Hda4iFvelJqDzB3a8M4kEb0GMk4kVeHnFJKaz6h0ovBGvbG0uFX5MXWd9Q9QQJ+ZdU1
	 X7mot9JTfT0IPIpNHf/WhRBpsgzwr3lDtpQsmWR8S7Yu01nRA//DpqYf+2hSX5AAUrcEo
	 DsdnE+jyxh1Qugae7nuFN4G7sQisQB/NjPD4v+eYNeTfJrNcok5sJRODgsbv39UuDVWlK
	 AOcZAX9mYPyDi9AZj1c0nmgqLpRYiIxfSSy00IPh/wK4mEs5JDVHGTTsUvTsO6Dzq7IYC
	 GvkSbJ77sje90phkdJ64tFkzvPM7uXHY8pFF/1oyZzlPJJ+rTmU+yJQHGTuUIoSot0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URYMDxHi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41033606A31A
	for <linux-perf-users@vger.kernel.org>; Tue,  1 Dec 2026 14:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URYMDxHi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7032F1F000C1;
	Tue,  1 Dec 2026 14:31:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135515;
	bh=E0ETFjnSl5h4bvvP9KfKEatDTxPxxRGalht2DsQK22E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=URYMDxHimWJALgXoNo9tq9SK1oVapfTyUyY8mkka9wA27SS+78eJesGA6cJ9DbiGW
	 fjAufnNbsnPRfRwDBeR0L1h4WtC+JloMF7OidKzwuo9B+xmaWRSRg0vWREfgBXl0LT
	 luo9DFNaizwX16sSu5sIx9qds0awNJgdO3yCEotB5olAk+PczPjMpmO2/IGonDP9NI
	 KjiqQx6qUHDBp0Ey0fhpaAujXw3dXis7QBO6+A/aXNYSaRoBSsjqg0/zePubqbLbjq
	 xSSZiwyzBW1wImj2D5UinGh91ZwXmzALy+zBWiIWEesyfCqhIZahYT816hp7KeScjx
	 i2mt+jdIs86ew==
Message-ID: <sashiko-outbox-243490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v21 00/11] tracing: wprobe: x86: Add wprobe for
 watchpoint
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWFzYW1pIEhpcmFtYXRzdSAoR29vZ2xlKQ==?= <mhiramat@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261130020252.32126-1-mhiramat@kernel.org>
References: <20261130020252.32126-1-mhiramat@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 14:31:55 +0000
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 11-patch series:

- Patches 1-4, 6, 7, 10, and 11: no issues found.
- Patch 5 ("x86: hw_breakpoint: Add a kconfig to clarify when a..."): 1
  potential issue (1 Low)
- Patch 8 ("tracing/wprobe: Add set_wprobe and clear_wprobe even..."): 2
  potential issues (1 High, 1 Medium)
- Patch 9 ("selftests: tracing: Add wprobe trigger testcases"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 5, 8, and
9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130020252.3212=
6-1-mhiramat@kernel.org
