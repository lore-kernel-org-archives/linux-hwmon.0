Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796057486;
	b=hpNjs5xR5VX5A+1bbJNU5xJyYkYkEaCBL2nNULTDrxKv+S67jXZFMBGbyvK9/+7tU5BT
	 x+sKhY8IBx3Y+avLlrjBKufmS8xOmQGg/iFQvPPjZLUP8qm9S8me5DDbGQTeSU8zz3edY
	 K+pEcv0ryoKrEKpHvAOy8fmKIK1tRNeMPkHLFh8mJqXsVJY6eeGz63C0Bpb78GCepXyOE
	 3A4zLwZ43ZxEnO2n/OqssJt1GW3/tYwfJ5M4OYj0TzQGy+giIOT1EcsWJzvmObMBZG1EL
	 PVslYo8lHtQaaBw6nsULtoz9ygUxzHWTyWeXqrPKiEvbsx63wRfROC1nMZ/GHi0Dc1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=jPcDkeX9ifLAfiG/MHaudmmL+4l1R5P+Aqlsnnh/jgE=;
	b=Ls+T27+LkL0JLn4GVr8lSSP0Y9zl5AivgNCkSPByWUsipNMOSsJw+5Ws/+uNN2RR/L4E
	 EAqsFb/MVnxrT8lk9kHq1wPYTe7vDMpne0cDtYVqOXQYMgS4HBA1Td8R8ko9iho8BJ8ft
	 Q02ojR349R/XJ8K3iIWHOMY3bYfBABAr0/VKWvEjEGLKWEmKffLFfqnYSHgbF6GU9Abmp
	 vaUE5EhOzFZv9Xz0t0uMr/5UbZahJgysQqcyLEv+ebvnvUz7hPnmz3sPo8kujIzQa+tnz
	 hB2rZPtltaY10ajNRt+NzU71LyoJFyXFEIRLYVxIZan5/GcCWbbBmFV0qMDTsQTl8vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p/sso1Ml";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33E82606A325
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 16:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33E82606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p/sso1Ml
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso5598562b3a.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 08:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796057485; cv=none;
        d=google.com; s=arc-20260327;
        b=shVIAt7schcajIitkWiVauCK3g30YYvSF76jUPgINhBTmYSqATa1DXnMPaHx3T1hwE
         RgXDK4Skby5cL3K+gTEbIsGCJykAgLUa61T2+r3ueE5Cx6dxno3NMOYJqJk6uFz4Smus
         Axo31uvKKopywX1365SbRfoiCM6I0Bha9QPsZFbVxTPJFlQEv8WwboyMLpKtzXIX2pZW
         WkhpgwCqscirv93Gg9XYlnzZGQ4dOj4Zibapf0fBNplwNQuZN6e4+fRg6gMqb6rZF//e
         5vtU6d/WXCe44n1osIgvka3Shhm69HbDm7hw3Mk7+ApLVjLAwusxqVAGV4RIq4vEhFwT
         9T4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jPcDkeX9ifLAfiG/MHaudmmL+4l1R5P+Aqlsnnh/jgE=;
        fh=NHVnxplLFskBSv+Ymj8thpLZBbLyxe5EWWvcjTOf/xw=;
        b=QD6H25DLrsT/Hh45yQgR631DSBnrkHvfnhtnNodX0Aq+1MNs7iHB6KvflVQwn3nXnh
         qkoEQIRLoZLFOa+JBCwcLI7dn98NIPi7X+CLpNpNJ25Xyvl+7NrpBErN7Sm0QCm7Ehlz
         hZNTLL1taIiWeAJNJ5FFsK5uY3U+hjJ4kTkzvNFCK0Ivc0ga2hlUNstU6YpPuyTMVw4t
         sowRuf5g+wWhLW6gkrkZEFjfEIL+sIAwuleccGv6qxbmgIfUMeS6pfX5XLgWxgMBFMTK
         a5yHXpcObz7WnQ0ktY/IVeu27uFIjfL8iEUNSstO9x3OytgnUvXAugzTFXEjQTaN16En
         82Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796057485; x=1796662285; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jPcDkeX9ifLAfiG/MHaudmmL+4l1R5P+Aqlsnnh/jgE=;
        b=p/sso1Mlf95CwLkG40HPblsnSPlPc3NBMsgNUBrnhKY1BpGJyUD5Qvz0wL+utvceop
         YJwI9zZZ3yE6m9/RsVKoFTI1NKc0FjZ1zDqDhpV+8sLYTgeIWfh9+8KYOMUORBAVa1fF
         ZPV37k7ZyRSayCBh9iqxD6mXXoEEMzrFhjd1sUUk9ZbhipdXF7iPRbmKtepkG9BEqU6I
         Psjh8ZRd1zyEqviutzMjcKWbm1vmShTM22zlGdxpyBdTBQ3M+rdLYa7kRgFlDLghSgOJ
         d4ZtLOzV7rOlVMJFeUDxdMsMS7zzddMS2uuJlFHNpi/lDUxyp63/e+XS/Uwi1vrEO4fb
         n9EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796057485; x=1796662285;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jPcDkeX9ifLAfiG/MHaudmmL+4l1R5P+Aqlsnnh/jgE=;
        b=fzI0g5eumULvAskqiStAAfD43T4rrXVx/5XNgQEIZENGMIuSPbpbP6eX3LumXn1EJi
         0UzUwdjZZnimfP87EYrWRaENY6eKHOVU9VyXAMTsf7d7eL4PkgqQal+haY1Y432w7xmo
         FnvWTEopEY4poplkIh7WGfAAI1SwUXkRTC739rH1CQK+Ow57c0iTD3a31phkTFnswgrD
         fQDFAXFNbp4s7fB24pJo6LqF1y3I8H6EviaoHBiMe0oKBK5PsJ2/9rhBSiFR+ydKwpyy
         Pincy3Kyx5cPU7pRL5PnZW7njQcruR0bcLMuzC4zfE3YAcJdDeeba4jevwNVDISoh94c
         6I7Q==
X-Gm-Message-State: APuU4Z/J8vXJlCOoDFV0jUCaMd6jv4rXve5+++4Yg/WbVMODZwbzqnzY
	tuR1baJsU42wbzCL4W+zYoDH5MM5CPOfh2Mq6KvOtko1HQUK2imgtsTZvyBv8A/y5ZMNL2p3v70
	c7MJIw1Xsn4td077OGfHtgBfYAovLCT5eIeUjqrg6Xg==
X-Gm-Gg: AZFdTZfqE579X8kjnUkuB33m6rmWI2DbwCyFPjEbhQbCoUVeEaP/aPZLitHCC3jsTy7
	CXwDt8nQFIz6ErXu2isAuFVIxQV8z3hVlEpyML0Zuxya3V9nFldzwu48lUj6rRFQsavIz819m98
	Ms+82wlS1ziosbHTSV/DZw+zlmd4w8ceN3UM5obhVwjBqqPZj60/6HHtdBqCVzkRtFlm/L5hnDM
	GQP5+/VYrge79uMYZtATC8AaCEo2BoM0YYMyB3xwqg7SNoGuKsOlTMc+ij5hkOhJwvxAvR8HFls
	r09tUqhKu6dMV5RFylFhJYyOwqokCM3hC+0NUsI8h9h65d4W+DXFqHZ7DzDmbe6h7SpgOIMQFu5
	DzducU5zPQ0wz8VDq9xuOt2AIZJQWpHX7gHnGYMclwsma7KPhBlWWrQh0e8rK/9JVVpNT4Rnl0n
	5K0g==
X-Received: by 2002:a05:6a21:4ea8:b0:3e2:3de2:5947 with SMTP id
 adf61e73a8af0-400ad19ded8mr27371392637.16.1796057485106; Mon, 30 Nov 2026
 08:51:25 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128200952.2935-1-jdenheijer74@gmail.com> <20261128200952.2935-4-jdenheijer74@gmail.com>
 <CAB95QAR8K63Dj1CyPuqLQxLbXmNXo0vDCRb1xuhkL2eV-DR4og@mail.gmail.com> <CAP-m2G5WVvhN9Q3_QVobJvFrt7g8co9HVxUOyJca_JeXy6HdEw@mail.gmail.com>
In-Reply-To: <CAP-m2G5WVvhN9Q3_QVobJvFrt7g8co9HVxUOyJca_JeXy6HdEw@mail.gmail.com>
From: Eugene Shalygin <eugene.shalygin@gmail.com>
Date: Mon, 30 Nov 2026 17:51:12 +0100
X-Gm-Features: Aa3M54oPx9eSmWfO-6dPJoQPDc6ydsd4rn8XRerdHZlgjAz-crONlDj_p0JdeoI
Message-ID: <CAB95QAQUEmE2UxFuRdKZJkEgQRs6-QRYgemrrWTerG2WrFM=dw@mail.gmail.com>
Subject: Re: [RFC PATCH v3 3/3] hwmon: (asus-ec-sensors) add MAXIMUS XI HERO
 EXT thermistors
To: John den Heijer <jdenheijer74@gmail.com>
Cc: linux-hwmon@vger.kernel.org, linux@roeck-us.net
Content-Type: text/plain; charset="UTF-8"

Hi John,

On Mon, 30 Nov 2026 at 11:28, John den Heijer <jdenheijer74@gmail.com> wrote:
>
> Hi Eugene,
>
> > Have you tried `temperature_blank_values`?
>
> Yes, I checked it on the v3 base. All three EXT thermistors are
> already in environment_temp_sensors. The common check catches -62,
> -60 and -40, including the explicit BIOS sentinel 0xd8 (-40).
>
> The remaining difference is a range check. The BIOS 2004 getter
> (PEbiosinterfaceDXE, RVAs 0x46a2..0x46d3) also treats every signed
> byte below -50 as invalid. For example, 0xcd (-51) is invalid but
> is absent from the common list; 0xce (-50) is valid.
>
> I compared all 256 possible input bytes for each EXT channel in a
> host-side check. The common list alone misses 76 byte values that
> the BIOS rejects. The v3 range check plus the common list matches
> all 256.
Why do you want to mirror BIOS behaviour so closely?

> This was a software comparison; I haven't measured which
> code a disconnected probe produces.
Is it hard to do that?

> and scope the extra range check to the XI HERO EXT thermistors.

I'd rather let the driver report negative temperature than maintain
dedicated blank check for each model. Please don't.

Thanks,
Eugene
