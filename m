Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973957;
	b=UwjXUiDFhTi5V6Jh0j8t/qpkC+PX2R+zjTiowquwLKSa76F3Z4wIjOcUvbFYqmuLFm+O
	 7QA/KRqgpPqa8vGukmPePjPiIqDH+Zq+k15RpErbcChrX2GgpEaOCzXui4cctaBbCVxoi
	 6pfBHLuoeuVgb834mM9ulFk0cWb74I7qAKYsIV6xV/N/wWcsirIDng/hmt0bJ2WSD9Zk8
	 z6lQov9EgUKJt0FSLlRDpGXoUXc84y5JjZ0ZsyT+jlfbIjpTEB8OSOKYfJGDg6B4kCnhG
	 fX53qdE+tt0mLgaHY4uYzzt4Uc/jiwI0PbUTOxE12j1IeHL7P+oSynJbPXs/dQStAvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
	b=bASPGhLvJCgDkrp27yuPKaorB6qTJmTvZcEpDRdVZxiSyvxV7wjNrICs2VymO0+VyEvZ
	 YG/0tm9Ec9MKBKDU3A3VP/eosf/mwKsYhJHf6GUyiVKmMVDJNKyjmNFrV2u9Q5/DIkVvh
	 4HKgt65KEy8YvofOXEouL375GyMoOsoJ7K6xMz5s+QTKKDEx2PO90/LAVGQxPxyAYJ+gy
	 AHaqZs4bzBnC3Tvps9mR1P/lQiCB7NO0iw04cIjPVtQuJKUkSJrnM+8CE65Pa6/E84PZv
	 umPH79KgvIcBQ+sg6G/VzEcRYAriLo5IIlwY1HXP3jHXQ+5tfqmma1u3+W8Q1Z5Yd3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2F0606A325
	for <linux-perf-users@vger.kernel.org>; Fri, 11 Dec 2026 07:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2F0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aYkFrtjE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso695728a12.1
        for <linux-perf-users@vger.kernel.org>; Thu, 10 Dec 2026 23:25:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973955; cv=none;
        d=google.com; s=arc-20260327;
        b=s1+7EPoMKfDDw9PlKx/+Czu0/4gkfKktpZkoXMhK1UmFuWtSc/MHcCPlKJljg745Ou
         XUQYTYEVnaNtBNObu7QyT4yTqr1DNjruPhAp8Nb6JyouFYIyueSNuCkf//mGZ76eZPwp
         J1LtZ6ci5J7REPFZi8lDj5Ub+2iHv9aPBxcG77nSh/5Fd/3rc7fSjIkmm+FviR6vb9xz
         40IUg798W/wjoRX0/t+09Uq3Xkpe5AbTgiYvH+uZPGcdSlqu7BHite6peKTLk1iuClOb
         TV0Q/5BwYTwGhZQ4+ya4mFLFkv0mXm0w0sKEbgHW0S8WHlSaCzgC9cWmuq7P/3Z5Yn/4
         37qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        fh=HGpSqlcoS0IqILXZVxWdFQ8/SD9RnF9HUZHimcdLgCw=;
        b=KDQbpu+CQtpv8uKuayiojFQ0vWSzLxNn47nnFKGKaiBLpW7HMBjS1ukN4gfxyjOHQE
         Z7pvKBdWM8MPqNvreHyNKakf8fiAcz8X4z3HVw58Vf2vkE0Qw4TYLmJqhhXdpXC5CZnn
         v3xrLfhz2dEhDYopOtgKbXOkwWEbXwotDkiVfE7y2Bie8WZ9hQYIk6+xwl/9b2W1C4oi
         zXn3OB3VkcICa3PxmJZVfnwsjFkC2urEqYcpBa+9V2ldCGs16wADwtcbwNTIpuM5Zbid
         xFnaLvMmGfRBgztOSNsTQtGp9XOS5/0MY/UJpzcj4M1OPElBxqh1UH7O5hkd9GoxkoRs
         9y7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796973955; x=1797578755; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=aYkFrtjEfijIT+CR7BxyhN8r4tpdopiTKEsFAhWeHMYEbZFU5d44hPq+wks6PFuSll
         aWb3lBYw0ajWdK6X9ziggRwh8+5PRuiVe9ULlIyR9BAc5fNa0A28mQyDlONVQQlO9Ww/
         kef659XU/+n1zaXZcSNhWBFsmBTrQbZycGPocKZC30qawN9XsF7meBJM+LUtBSJQvY+V
         Y9ps+HrSgJD29ZtWy+ZqfAoAgozIwvSw9Il8kWqYSH/wIFSf+SvmbWcx2rQLCCAMjQWR
         ty+onVBnz+I6PqKBz0o1kO3sKrDioJp8BPy71gtOPknfBzQhxE7wUmnGm8fh+XR/cBHk
         OZww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973955; x=1797578755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lmpKexhmUBUyr3dofm5QkpWTM5ekh/sQyHO0pZidvI=;
        b=ABvNLph/r5AeMQDyo86mO+4jvxfFW3Qlga+N2YFfJijf69fK0h0FuzWXvhVbmWgow9
         h5yLcRhuy9BJMb1msBKyZAvuHlkibYqQYSHeqI/YhuO1OuhFfAh7BK62Y73+NVshcqRm
         8efX5Bz4ZFCbCdfEXauM0/cWNMsRNi1rHZxzMCCWpA3GIy+W0hkA4eNRQJDS7MB9fj/5
         31lwEzqf/K3ANACXnLelXZbU/OymaTSK4rd9Vam93KJJxG/ogkDk8lyIzWstN8/KVM9r
         BUImrogGBt2J570++niERn2cLohIAeL4ZS8D4HurMSXqt0AXdIhQqvZxt2V6Gs5QxI5g
         pH2w==
X-Forwarded-Encrypted: i=1; AL+hErGKkRzM9xHOsVNSxXKwKyuHysXS+pFQL/5ZrOfT/xw1gtZLH0gCLIulTyMraztHDGlQfarWKfMcVoNpvVQMyRqa@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ6o6OG4oz+QK4pXQ3dT+dk5OnGZo5OsL2T2iNZVCUvKohwBx2
	fMQkddKm2UOcylamvHxI6X2UpW3lDlHufkhFmCRK13PbwV9bQtHoadSHzO1ibujkEDBBftZj5bp
	vDtryvgKJsn9riwxLd7AaigXnV8aeGMmWpn4H9Vk+Sw==
X-Gm-Gg: AZFdTZc8rxH2h02BIXcYZg7RA5ItAffEDWrohOxDLHklSBW61H673gtWnlnU/ge4CwT
	oD85vp44DhR4BRNapIazOZbsCBEn7F+LEwv9Xs6lJIo6OnqjOTXP+G5KSfRH0AaQY4Zgsi4dRXR
	oSDxEWqF1WAAqmTWgFJNayjLw7aH10lpxakCLq8Zh9s7swP9t13NWO5a88ciU7erWfylQs1RM+0
	PkcsO5Wh/U0xFCp/E9OTV45WQrTiZxMbYPZFpmMg2m8+IkbwUoIKk1B/SOS9PvK1ZWgvcrOd4s4
	4dhDsMSSqIp817p4+WPcPcyzz9mhC+G1YhMXSwmscGX1pIpj1dXzfHbgF8F9jEe7jzszofh659h
	pyvo4Me25DiPZuHf8o39yvtLCI+DVHCfZ/z8HlTw=
X-Received: by 2002:a05:6402:1941:b0:6b6:fec8:d0a8 with SMTP id
 4fb4d7f45d1cf-6c16d654af5mr1075620a12.43.1796973955053; Thu, 10 Dec 2026
 23:25:55 -0800 (PST)
X-Mailing-List: linux-perf-users@vger.kernel.org
List-Id: <linux-perf-users.vger.kernel.org>
List-Post: <mailto:linux-perf-users@vger.kernel.org>
List-Help: <mailto:linux-perf-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-perf-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-perf-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-perf-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210055041.60488-1-cuiyunhui@bytedance.com>
 <abd14d56-0293-430e-8492-cc45e4adbdd5@picoheart.com> <CAEEQ3w=HcSCqMh478WXYYc5YmmLPkx1QY-DJiYgi_4=1Sr8Avw@mail.gmail.com>
 <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
In-Reply-To: <0f5989ae-1f0a-4652-bc06-55593f88b6f9@linux.dev>
From: yunhui cui <cuiyunhui@bytedance.com>
Date: Fri, 11 Dec 2026 15:25:08 +0800
X-Gm-Features: Aa3M54oNcCi3wW9RAKUVKYfwzLuEkjBbDViMI6P9b0kEKlHsyEKavZq8jyxtSnY
Message-ID: <CAEEQ3wm6+BDXFVJFQ2rP7VNHuZrouwPY5_z17_kLNBQ95mFd8Q@mail.gmail.com>
Subject: Re: [External] Re: [PATCH] drivers/perf: riscv: Fix crash after PMU
 driver unbind/rebind
To: Atish Patra <atish.patra@linux.dev>
Cc: Yicong Yang <yang.yicong@picoheart.com>, anup@brainfault.org, will@kernel.org, 
	mark.rutland@arm.com, pjw@kernel.org, palmer@dabbelt.com, 
	aou@eecs.berkeley.edu, alex@ghiti.fr, thecharlesjenkins@gmail.com, 
	linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Atish,

On Fri, Dec 11, 2026 at 3:21=E2=80=AFPM Atish Patra <atish.patra@linux.dev>=
 wrote:
>
>
> On 12/10/26 7:46 PM, yunhui cui wrote:
> > Hi Yicong,
> >
> > On Thu, Dec 10, 2026 at 4:44=E2=80=AFPM Yicong Yang <yang.yicong@picohe=
art.com> wrote:
> >> On 2026/12/10 13:50, Yunhui Cui wrote:
> >>> After unbinding the riscv-pmu-sbi driver and attempting to bind it ag=
ain
> >>> through sysfs, a subsequent perf_event_open() dereferences NULL in
> >>> pmu_sbi_ctr_get_width().
> >>>
> >>> The built-in driver initializes a single PMU at boot and has no remov=
e
> >>> callback. Unbinding therefore leaves the original PMU registered.
> >>> Rebinding fails with -EEXIST, and the probe failure path frees and cl=
ears
> >>> the global pmu_ctr_list still used by the original PMU.
> >>>
> >>> CPU PMU drivers generally do not need manual binding or unbinding. Se=
t
> >>> suppress_bind_attrs to disable these sysfs interfaces.
> >>>
> >>> Fixes: e9991434596f ("RISC-V: Add perf platform driver based on SBI P=
MU extension")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
> >>> ---
> >>>   drivers/perf/riscv_pmu_sbi.c | 1 +
> >>>   1 file changed, 1 insertion(+)
> >>>
> >>> --- a/drivers/perf/riscv_pmu_sbi.c
> >>> +++ b/drivers/perf/riscv_pmu_sbi.c
> >>> @@ -1587,6 +1587,7 @@
> >>>        .probe          =3D pmu_sbi_device_probe,
> >>>        .driver         =3D {
> >>>                .name   =3D RISCV_PMU_SBI_PDEV_NAME,
> >>> +             .suppress_bind_attrs =3D true,
> >> reason for not fixing the legacy driver as well? the
> >> issue also exists there.
> > In my opinion, the legacy driver may be cleaned up separately later.
>
> I think it's time to remove the legacy driver altogether. It was added
> because there
> were not many platforms supporting hpmcounter at that time.

Agreed, that is what I meant as well.

Thanks=EF=BC=8C
Yunhui

>
> I think there are enough boards available now-a-days in RISC-V that I
> doubt if legacy
> driver gets used at all. I am all for deleting it completely.
>
> I will take a stab at it once the counter delegation series is merged in
> 7.5 unless someone
> objects to it.
>
> > Thanks,
> > Yunhui
> >
> >> thanks.
>
