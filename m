Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444733;
	b=lK5Xa2UTTwPZvlFIZbCipdjzrM5JTMV5ArQOO+FQ/UCpUkkvWTxVQtUwK3liVkHKFhnA
	 CCSoLylN0blfCcW/uk7x3/V5pK4apqMhdKQJmdEc15dwm1VhklQSDdevZc+AKNX9mTpGp
	 Tn4JxHR2u/wJgt2lnYqblAPmaLOZWppMderA/RHi114M7ZaxkEkQtnVdL3wXcBTRAWZJR
	 3sfjShbeEwAn1Z1YlR7G13QuyxZKehSDzEXapnBC4+9tyiACAH7C6gWHB4smTAlfUfqch
	 jqFYzZTmXOk4u+OSIsRkT+7w39jzxVP+eKDAiMW0GlWaSdiA1KveW8kv7Cbs0ZWFjHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qDbsvAKi9jg1vt63Ul6AFp2lknXz8N+XzoWen04xXzY=;
	b=1xzjAz4ztavEf2/tn8jBkUFXWsVgWvjsYGMDSz0F+BhGDBOfbFr2jb8k1DjiaJPumZxC
	 lFn7sX1IgbTAqZKaoEHyW9AjLU8bCdmgb7yrbRGjZa/eWVYnVRCkKyk88fIeFvFhLNuq9
	 kGi6Iw9LGmhF8BihWJTDHJQ7XmT3E7gEaHddrgdOmC3M1cZfPwDYGZMDLUsVGFUDiRVDV
	 4h7U5V/7Jcz2HKUuRnNOJaGA2nFOLPZneCJ9slZPo/ZRtIW3FilVVRAvvSzIRcZC5mp31
	 lHuvM/VqYZQeUw+eadJZVePLjcPgtNdSMpM9Ve4zZipQF56OzGB/1MP6fndBLemD9mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKvwxyDY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37D6606A698
	for <linux-perf-users@vger.kernel.org>; Wed, 16 Dec 2026 18:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IKvwxyDY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CEAA1F01562;
	Wed, 16 Dec 2026 18:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797444733;
	bh=qDbsvAKi9jg1vt63Ul6AFp2lknXz8N+XzoWen04xXzY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IKvwxyDYSArLKpoQaVTpcw9lbyukNpq+NQFKd/PErL8ewXF5g4znvU6vgfglEbJoE
	 2q16psbJUZnDg4G6XAcYv6PXlB86A9wG6rZ2oLHBMNa5J4Mkz9fLBtFQ+hJZPo8+h7
	 drj0xAwVyzKWIsSsi+wYOiJ8VT2JcJSTXS3cMPDspmBw7iuuk5EUezX5YTVlnt1EDK
	 3ToHBOUZOTy0MgaL9HGpoDhn7p171fh3III8o3UrPGY0vQbTY8slQrLPnZqZAVbrZm
	 i9fQFWpuKxix2AEs3lIxBCcJMSH0eDozHwyL0aufzeBhCerN44q6OVMzskJ1pBP0Oh
	 Xn7oAah4nry9Q==
Message-ID: <sashiko-outbox-273642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V2 00/14] perf/x86/intel/pt: Fix tracing across kexec,
 kdump and suspend
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adrian Hunter" <adrian.hunter@intel.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261216173958.102826-1-adrian.hunter@intel.com>
References: <20261216173958.102826-1-adrian.hunter@intel.com>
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
Date: Wed, 16 Dec 2026 18:12:13 +0000

Sashiko has finished reviewing this 14-patch series:

- Patches 3, 7, 8, and 10-12: no issues found.
- Patch 1 ("irq_work: Re-raise pending irq_work after system resume"): 2
  potential issues (2 Medium)
- Patch 2 ("perf/x86/intel/pt: Stop tracing if VMXON has not yet..."): 1
  potential issue (1 Low)
- Patch 4 ("perf/x86/intel/pt: Do not enable tracing for a stopp..."): 1
  potential issue (1 Medium)
- Patch 5 ("perf/x86/intel/pt: Do not restore tracing after VMXO..."): 4
  potential issues (2 Medium, 2 Low)
- Patch 6 ("perf/x86/intel/pt: Fix throttle NMI racing with even..."): 2
  potential issues (2 Medium)
- Patch 9 ("perf/x86/intel/pt: Fix AUX sample NMI racing with ev..."): 1
  potential issue (1 Medium)
- Patch 13 ("perf/x86/intel/pt: Stop and restart the event across..."):
  2 potential issues (2 Medium)
- Patch 14 ("perf/core: Stop task events at reboot"): 1 potential issue
  (1 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2,
4-6, 9, 13, and 14.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216173958.1028=
26-1-adrian.hunter@intel.com
