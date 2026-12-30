Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621417;
	b=qzlYwvc8+53lfzYSMz8DmTNev+eA96jcJ0/354KbLfH2RMe9DNET0rz/B/twmRsZ2zDt
	 CjXYR3qSdI/3GypD3YmoZ7PQfzXkxX0iPUrQV9lOuwxw5FUPNY4IC+MNWeUoep2bG5MsD
	 7AEqoalkJ0VzeaRdTPS0HvuLlWrsxSQhUI2dBuz2nyWi7HjQeosOI5GlBGQGbgWZFjL5W
	 lI1PJWrNPpFenXE2b8I6qTS3HnlF74H16vmNNZXgjTNwqe/49v0Px+m4V5gXqcEntMJM7
	 xqIEfaaFe+Jo8udsiSeFJN36lIllBhwy2FADa89tjbsP9xE+lByb/GjOxuajuZP6zow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pBD2rqYvlt5wwGeSGIg72CmOm/eut7mr8sNK3D5t0k0=;
	b=LHbMDF0LrIvyTK257AvFvSVxPaXZPk7URNPPecmNt37yn52fGkjqB2dkUyghjykVoJGW
	 xfpopRVI2tdRgCskgqKs6wnldsw1gvdRKzW9rJkbzJ36u1IER1hLBajGL7L3flQI8F1Aq
	 +9kvCtYMGleMGqwSEU07W09elkvJv3ypalLhRuVORhmmtgijdz+hGqi2dksmlpg4nYsuC
	 Ll8zLaGbWo4eZfLCHDQMq9CG9KS3v59SeXL3zB1J+dQHql2mt21edKQeNCkt60QYmka+h
	 2xgKTNOU2rZXnfxJIK+H8oNZ/ew/nMhOLX4EAtNnkGqgvF4PyyFVqsgKWM8I8K0yCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP5plv6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B2606A31F
	for <linux-perf-users@vger.kernel.org>; Wed, 30 Dec 2026 09:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AP5plv6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462F91F000D9;
	Wed, 30 Dec 2026 09:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621417;
	bh=pBD2rqYvlt5wwGeSGIg72CmOm/eut7mr8sNK3D5t0k0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AP5plv6ZhMhhMnsMkR/kfquSXpQF1juqMSSyjq3vRGwpiKxqt2B/dk0bAs/IkHvjN
	 QBGmQYR4fcCEoWpUi9YMFvWZxhvenAGfr43Rv7c/RsZ/T0QF/OeBsKNLri3XB60BSk
	 2lyQbQyUW00KJJ/PmpUcel4Fv+egBS1Mg2New/+NaM5UyCCkrRgPpFUNZ7Ytj/7XfE
	 5e66i7ttAb6+Dseu//xchD7sRPcuWr8ClgIOXseT2aeAoMRkftgQYZKLfSdY8UDgW8
	 337e8K5wC7RO+RYTDR4AcQz3E3HFjvFqmPJ4Z4mC/z7InEJQ/vAvbnFC1uh98dwmQ4
	 xzLLOxn5L7trQ==
Message-ID: <sashiko-outbox-292542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/6] drivers/perf: riscv: Fix PMU counter restarts after
 overflow and CPU PM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhanpeng Zhang" <zhangzhanpeng.jasper@bytedance.com>
Cc: linux-perf-users@vger.kernel.org
In-Reply-To: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
References: <20261230084153.81032-8-zhangzhanpeng.jasper@bytedance.com>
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
Date: Wed, 30 Dec 2026 09:03:36 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 1: no issues found.
- Patch 2 ("drivers/perf: riscv: Restore event state on SBI STAR..."): 2
  potential issues (2 Medium)
- Patch 3 ("drivers/perf: riscv: Keep throttled events stopped a..."): 2
  potential issues (2 Medium)
- Patch 4 ("drivers/perf: riscv: Track counters rearmed by overf..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 5 ("drivers/perf: riscv: Resume counters on an empty ove..."): 1
  potential issue (1 Medium)
- Patch 6 ("drivers/perf: riscv: Restart only counters stopped f..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2-6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230084153.8103=
2-8-zhangzhanpeng.jasper@bytedance.com
