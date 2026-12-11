Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991696;
	b=ts9PBKdfrdaJXhkG9TE7I/Cy4EmwWJLIyD7WYBXUWVwqbqy727wrjILL5w3lQMRqazPU
	 F3dHHIjTJNaGEDlWiVtYF4uFvYKQYkGEK0pK2EVUbhxhFnml9q4Nf3l612EGNuk/Xx/3u
	 0pxjv8xX2+kYxNcd7Sw/gbZb+/x95Va7HgN8DWLdg77+BymFRs44RomiNi8subjj/rrxI
	 J+5Onq6QVLt0MjwU02NP+xyYfyliSifYftr6l+sboOEEVpT+4/vaeqSgQuR2S+tnHZ33e
	 jej7wviQEv2QdGfXrVPaqBXX9+Ah/Yk8r685IDl44XH9sJi8N1iO7grS+LeVMfsBnug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991696;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lNswawSQo7q2aDUC2K1gbbcT7OVsfLQmV5guAWNkJt8=;
	b=lTHLco/0DPnQ7aqc+UJPJ6+gfLS64r4m5wgUZkOZWqgNJz7NU6hXF6XS7vFwvGGIwuGo
	 ZXS3EE6Q5FH7MGntPqehniSUUj5nk/AQVSjDs7IFMyrgqt2enaCWYk7wechOKgIdCrbxk
	 5Aoz/csiPo4XZfGTcdp35fPuQhsnJQGOL8M2Kkf8MOWrq8HXTnDVF+j5HtyaZa9sj9lxk
	 4waNaX8cmeBfFDfoIfU9WESJPZ9h/L9wm8sMrdBpCSPwCkCZInl+kpbZfkEMElbxcqmFK
	 vvduwIHz959VA3GsdjaVLJGnHxcS5CyJMLMBJIDR8j0RXnYNMtoSdWIpzoqPklf2MLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="R2F/fs+S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE34B606A31D
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 12:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2F/fs+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7B301F00A04;
	Fri, 11 Dec 2026 12:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991696;
	bh=lNswawSQo7q2aDUC2K1gbbcT7OVsfLQmV5guAWNkJt8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R2F/fs+ShH1V/A4UZRqBIPqTIVhMHKlIn1hCqVX1e5R4K0+jw1cMsxFNTp6iKbg5T
	 Q/MjvI6mbenhKELt7ffvNuklfMalX8umMC2Qh+qLAQkIZEyJTe+2GN9XhUXApRM1lc
	 eMR7TOdQaHo2Q8If4RUM2TxJ1hIgWEzsh/ziAQbNpRRhLDlgcpi7Kv4KpPf/5Fis8r
	 flJs+Gsr9Q/W3/MZveTbRC35mNJP1NcIkHiDoF8Dq8qP8Z2FylT8zma1rswMIeKw5H
	 YzdOUJkJLFuac+7+AJe4rPRm9fIEyPCBsntj/ItTbF9htNMQmtXCXDmdc5a++AL/4I
	 Azj4zk8yE3asA==
Message-ID: <sashiko-outbox-263367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 00/10] Add Counter delegation ISA extension support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Atish Patra" <atish.patra@linux.dev>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
References: <20261211-counter_delegation-v10-0-f1cf3eba83ab@meta.com>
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
Date: Fri, 11 Dec 2026 12:21:36 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 3, 7, and 9: no issues found.
- Patch 2 ("RISC-V: perf: Modify the counter discovery mechanism"): 5
  potential issues (4 Medium, 1 Low)
- Patch 4 ("RISC-V: perf: Implement supervisor counter delegatio..."):
  14 potential issues (3 High, 10 Medium, 1 Low)
- Patch 5 ("RISC-V: perf: Skip PMU SBI extension when not implem..."): 4
  potential issues (1 High, 3 Medium)
- Patch 6 ("RISC-V: perf: Use config2/vendor table for event to..."): 7
  potential issues (2 High, 3 Medium, 2 Low)
- Patch 8 ("RISC-V: perf: Add Qemu virt machine events"): 2 potential
  issues (2 Medium)
- Patch 10 ("tools/perf: Add RISC-V CounterIDMask event field"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4-6,
8, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-counter_de=
legation-v10-0-f1cf3eba83ab@meta.com
