Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797430636;
	b=GWgFMPwvYnnPtFi0FdH2yna4iNHgfpe/ou7qjiSAIdXQEpvX3fQgNc3qH5XNcb2wHPer
	 ggNEk0vfkxxM+seNXPD3hxR3D8yNOBKUm5E9eTxOqRDkr4qT30Cz9bJ3Si+PzwzvupvlQ
	 W3l209v893/Za0TG/R7kUiVFWa0p3psVtnQVp8Y9MLO2AYvtw4WM6x92D1xo9Y751Dssn
	 keEqskcaWZREKMu70YbVPIz6UMGQIVxXIeA5//IAenBPSj8u3aMAvE72wzENlBiXt7lUL
	 bOTxW6xH2EwyA2K7kV/Y70FnUua8pOKU1g1uWzmxyTbZQh3Ighi7tVogCrS9Yiq1+Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
	b=dk00gQ7Gx2xSQcPScEWu8TsCywI8EyXH4CKLJ4Ic0LaBDZs6jNJVqv53YMG4Gs5P99dn
	 NIG7yHtJAjApw5Zqphz3GZkna/pgCLjSFPDADtGczwQUMpIRFOlpKERQxeEeqnWR52voC
	 ayBBOOkEo0zTogiisAIjgqR6Zj09T0BRSl0evvFqRs2Be2aWuJpte44FETDfBwvyr5C9/
	 N961TFFOTS8B2M9E8wm8Xq9eIcVe2ArF/5VKvX2o5nNsG9ek+m4LpAInPgtX2LnGlYUs6
	 67MiGG87zzUa+NQqcp/a2x50YoO+JZBS/yAV6Y7OY60z7Z4Y6DyA6KSj0Ji1i340rKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LirHGdmJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84BAE606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 14:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84BAE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LirHGdmJ
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so121603a12.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 06:17:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797430635; cv=none;
        d=google.com; s=arc-20260327;
        b=gzxFWwEg3IbbXFVa+eZIp0GPem+G4wS3QxQpSHBXAttBBqfNGtno9oushK995UVU+l
         e8WcdJSL1zoNxZblcRtsYkCo8lZ6BNaWljj4UIieM7nPv5HV42CGXGBmi1VFi2oeduR5
         /Ze4ciEpEP7ot57IirAagTkx3u5Ekq4c4HcOo1zb0shu/poIXlhLnySyr97sxEbqo7gN
         qj1uCWUzUatzSzbxUnuynh0sqZthaQdPdyU3sQLWA9Dl9cbW3zZXlidLkMx8ZD2KBfgn
         Z2ry+1ATsJwZVavO0T4o45ziIEDmdDnXVnMp3Hs351ghoGInIxWAUsAAuDwVkxlYX0jB
         6gBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        fh=ZHp/vbSh7F1a9W0KVMaIdxJ8MLGjGFra00B33Otily0=;
        b=jaAFD1YhMgVZMfs4NUypxzYkAiikrTqHd0c1RuozFsQ6saemhniit3OEhbzHyVw4ML
         kaq0xxuJ7Nli41y5ZPh350kG6tGFEKpolk/wKvvfDqW3Fu98IsG9Y2NEeO/3BJkW09rA
         q3D3ufDhqTZ7ZAAg9y7Zxlm83W7MLWilhhzoJAcVwvnXdmiRoY8YBQ22IGA3NIs8/aA9
         aufhHVzrG9To7qPqPP4Ci5W9sggfy+hmHAv5LUPXYP4fWR6753qN97szC4LxcUza5T32
         vBIm0262soWTzLUpF5mnSJ1OF8tpxQt6MMvno3PID1gFq2FEy2CkWYMnML/ie2MD3gkE
         +UyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430635; x=1798035435; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        b=LirHGdmJtDIX/tvgBPbVrGnMDysG5lqy3+yiSI3YStVrRGl5l70o9flb5Rbq3XKDgo
         CcvCMrYwsKgkovH5lI5ipqSTFTIqJWULNaPMmhP8Xa6KNOwGcEL6s0NCV6ncTuekOmrc
         r7C8DGKWLHUxKPE4THgOJNlikqvV7ST33i/OA66a00RPu7ZFmf2A8jUiQHj9qXb6wa+4
         7FHsEJs0go1+Noe+F8YbKHrOA5OYbc+bX2IDlVfpn+kcKcRefXsagKJLDzG5kXxlQ4GL
         c8wd9kyUIl3ZDqe7LJ2DDueOvb6iQuxXr6/bIkT3/Yi7jngTsJdFvyChUbplXF1XcG1f
         wrig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430635; x=1798035435;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gxW1wDXHMtreWNpuXkY0QCPS85O4tcKGDXnTtYArlms=;
        b=Ksump9yQuGQmxhBy+exg2+dxQMWaWg0Nu/SQFziohn6hY19zMI0Od57Cq0ESu///N4
         87jPPlBprKwVkUrGvydW9fPaJI7/H21+5sxrW2MBh8sWzr86SvQsws08Vz6YXpzcxOya
         GP4h6C1AvdVhxB0DcFZd+8Oy3Tlv6FbhptmNtChrCfv/hPUjv+M2moff67njtSthUme4
         qDEOKxr5fXgbSDDbfta9pCoNw3XdyoKmzgIXcyFTjWjQiQ4XreRiILOoNcDgUEXF7Thk
         1cOU1Qw0Pz7RQDEubpve8CQg1YE0RiGeY/Qii9eVy/haXgv+8wj790wqra55B4zwpnsV
         s0Qw==
X-Gm-Message-State: AB4q+uFHK2IN9nsLJ+Z3GvQ54oicWAlhiSHWwog5UceNxKjEPnM46e8s
	6MKT+qXeUsin9V3DjPeMIunK1Fn3cg9fUDeag96ZMvsZp4TOyj0PmLp0Pfx1zv8G+sHTISIyont
	dgo7HNVig+fMicCYcERZAzv49UW4BJWw=
X-Gm-Gg: AZFdTZegb9XtnjnLlr8V2eiSd4gRiVjsYUSh7O3yckRHYvgoaS1Dh4f5N7c3CedUxY1
	6YRmCYOYzTy/eDS1U8sYD8ifFjAUofT/CgaQNXmP2dxX/gMTfqO+imIw3earpnwqXopbHkEn7qS
	kyiBSR2yyCtxAHiPNshmgOPNhfwB6HhBP+vavm40Q1Ssm26/QwSq6lh6AFiQUdArhIMSnUxhVJS
	imrVB3/c7seD765UhKIZiEWHFn5UPCobxuL++Vaz2j2Td55toyeE9yI9A4nVUhap0bociO/GTZG
	yllzQOeOrrTJxyP048tJkEzcAHGHiFYNAsP5Li7/YQ0K8mEOlqdyNB37Sr6SGike98Zone9bASk
	zLmKl5JGxTep5rD5H+1wPH46xSOeHem7083hLBd0YH6e9gkIhKhhKpNEaNxYpWR0D3s0ll02X8z
	xvy/o=
X-Received: by 2002:a05:6402:21c6:b0:6bd:2fdd:4d32 with SMTP id
 4fb4d7f45d1cf-6ca8fc066demr129452a12.1.1797430634790; Wed, 16 Dec 2026
 06:17:14 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215221920.147435-1-killallthehumans@gmail.com>
 <3b82aae9-2fec-4816-84e7-2d16895d58fc@roeck-us.net> <CAMXKxQA6Qq2YeeXsyGm7Z+V0=vuvcy0NSk1f5U=xACg3xeXcMA@mail.gmail.com>
 <b75f7ec5-3576-4c54-a6fe-2b3b681f2dd1@roeck-us.net>
In-Reply-To: <b75f7ec5-3576-4c54-a6fe-2b3b681f2dd1@roeck-us.net>
From: Darren Horrocks <killallthehumans@gmail.com>
Date: Wed, 16 Dec 2026 14:17:03 +0000
X-Gm-Features: Aa3M54oJgeMWOvUtQhe9in2o6nMnzngOEoTtP5nJEGxFWEmm1C9sjs0YswrRVq4
Message-ID: <CAMXKxQARaqeQdTBH+VOiexPMok2xpY=_OThBtm38WawsysxzWw@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (nct6683) Add fan control for MSI boards with NCT6687D
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Sorry, i wasnt aware that section meant that i needed to use my legal
name. I will resubmit the corrected version shortly

On Wed, 16 Dec 2026 at 14:14, Guenter Roeck <linux@roeck-us.net> wrote:
>
> On 12/16/26 00:17, Darren Horrocks wrote:
> > I am a real person?
> >
>
> Oh, please. "bizzehdee" isn't. If you had signed your patch with
> "Darren Horrocks", there would have been no issue, because then I could
> at least assume that this is a "known identity" as asked for in
> Documentation/process/submitting-patches.rst.
>
> Guenter
>
