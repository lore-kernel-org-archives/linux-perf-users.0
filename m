Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380705;
	b=gBBhsC3wxMS6Ct+YRsv2M2yJJA5UnfEAqgNCPNb93qsfMeLBFstkf+JcGxlK9s5VpQ3X
	 7waWuRwQvT/VLCuFTKkp9Qdqkj5Fej++omGPGNixQ1b+PnbKjNG1yNYHNctsUS6w+RPuf
	 qnhsk1YzwU26tBvpmfCq7CWb2bafZLeDx0SrxXIizHYnp/5yhLywnXHFqL9+f5VzvQOhm
	 XIL1NtyYfbLYwvyuy4JDtEa7fE8cAxfrQ/TfZMKrutFixOqlvWqMwTJHAtsPiZ5tsFmoF
	 ZHzVznhlQuubvbojzBD+lgGwZwAv2WpUoluerWqrFN5ybQ/hFvz6v4SbUl36y1Yh9vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380705;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sMeXI4o3eWDxBxZTYqjNm0isfLQ8M+8xJrHWTIjvb4I=;
	b=0AVYT0FDHr0YxQPnLq6yfrBUhixu4f2CBN3Ura4CmFkoXezA/eNR2IWjhHKJB8FgjNuF
	 rhT5NfU2S6ZEdvoJ5+szOKD/QhK5LXDQP/fi/NtoL5IxWXRGUSDcTN8RfQAjaDz8894sp
	 LnmLHzQuaqoX60XOJfzFti9XvLNzKQt++uXAZbCAuutncPeRtj9qr5JZ7ynCwEZjz6Nhk
	 MiM2kqVXGGM1Q2ZeyQjsVBFDl5rYTsF/YRS1idQzOFyWiJz9maOMGWVJdiP8zY1VfV2vi
	 uIqJMtZbMrjn933LgQmNwmpHpb+xre/3blb4DlXws3msiXWN8xOdlejIwJTuq/jGWbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCykdKHn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E603D606A31D
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 00:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCykdKHn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 774C61F00936;
	Wed, 16 Dec 2026 00:25:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380704;
	bh=sMeXI4o3eWDxBxZTYqjNm0isfLQ8M+8xJrHWTIjvb4I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BCykdKHn/Bof58L7NCDPvaUtpGniSU8CF85fUxcXDTPb78gn2In93taKPqbv8ZCac
	 yYbEQB6GaTiInZLTae1N2Xu+HXXmsDGWrcD6+ghQSlgE5gCpqcCYVveGOPnznJ/6x9
	 zrZOpPfjPsFGvrkKqDT46Qxlzl1BnniqJEAAdFHwuTII403/M68GbJlssaroMbExQ+
	 RbNrq8BypCQv0QcjaDhcmAU1FsXtZ4p+5c1yE5J6FOzeLdrHuOJXMKXuKSp0n3E6Vy
	 RNK1tVn48iQG85zHNgUij+9kKJgU/1v6kLgu8B+ORJyoOL7LcwOZ5WVGH8YEhSfeVx
	 5w+usLeeHOnRg==
Message-ID: <sashiko-outbox-271698@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/6] perf annotate-data: Split three operand x86
 instructions on their last operand
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arnaldo Carvalho de Melo" <acme@kernel.org>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216001035.571700-2-acme@kernel.org>
References: <20261216001035.571700-1-acme@kernel.org>
 <20261216001035.571700-2-acme@kernel.org>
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
Date: Wed, 16 Dec 2026 00:25:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] perf annotate-data: commit message contradicts
  update_insn_state_x86()
--

commit 0da2e57697b521bc707eb71088666313603ffcd5
Author: Arnaldo Carvalho de Melo <acme@redhat.com>

perf annotate-data: Split three operand x86 instructions on their last oper=
and

This commit updates x86 operand parsing in mov__parse() so that instructions
with three or more operands keep all source operands in the source slot and
place only the last operand in the target slot, adjusting x86 memory and
%gs: operand extraction and RIP-relative symbol substitution accordingly.

> Before this patch the same run fails 74.1 with source "$0x3e8" for
> "$0x3e8,0x8a8(%rbx),%rax" (see 2/6): the memory source sat in the target
> slot, so the imul invalidation in update_insn_state_x86() hit the source
> pointer register (dst->reg1) instead of the destination.

[Severity: Low]
Is this description of the pre-patch imul invalidation accurate?

Before this patch, "0x8a8(%rbx),%rax" landed in ops->target.raw, so
extract_op_location_x86() saw '(' and set dst->mem_ref =3D true.  Because
update_insn_state_x86() guards the imul invalidation with !dst->mem_ref,
%rbx was not invalidated; instead, %rax was left uninvalidated.

Invalidating dst->reg1 only happens for a register-only three-operand
imul where dst->mem_ref is false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216001035.5717=
00-1-acme@kernel.org?part=3D1
