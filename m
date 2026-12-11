Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796951233;
	b=vfFJTSsnuLVtlt3nbcv9yTByNsYW5xtrzx3Hxjmy4dm4iC7mSX0bm40kCoe8eSj4THOm
	 f5L+HbXswxNDfYo2hyASpTVx52AcpWnVJbjOJTGoLHi44OlHuJ34jTymZEZkklVurS0l2
	 x3m51ZDzHi9n+7lBTvg0YOWba1bzxar2Ue/7W+l1vZh36Kvj3fX9A6YYefeTM9s5hnDPW
	 ITkvPTyJnVLXNyY5ux7mtBbBVE71VdLrruuJYkOpt7lfqPa5bqPuGduVFhFbGdo60DzXE
	 XGEwPaDogHuoQsDlCXQmNt7fpLCAqInB7N7hJlCieXtb8AWmsg9mngKWEcqMUo+/bRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
	b=tbMAgMJx6ksWnFWY5TQil4Hg5t3gdjjtV/H8x7xDekg915QRDjSV3O8gCFynTX4qfaaW
	 MN6Wk3ST3RSxe8oKTFwvZ4qwzbCTbXdL95vMzD+Ay+ug3qqEXn77dJk3bkU8dBgsyqUXm
	 cmwWnJ/Aa/lF2E9+8yfBSZAC7cePHzpwhjvM8k0N3A0MXRpjvUNLJcYapGfN1tYTIJdvs
	 hdKXZGASL0G9CQ68FdzTDO0ttV4AIWCmnp3GuKpt89eFqncrejaC83mQFVl6twlOUUmd+
	 yDkIDODTb4UBq3tYZ2UKDkzBSHQCW752PxeTS0n7v64dhnVpBlH7M3vkzuq//8OrkzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn;
	arc=fail smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE56606A32E
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 01:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE56606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HhAsaZpn
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so235946e87.0
        for <linux-hwmon@vger.kernel.org>; Thu, 10 Dec 2026 17:07:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796951231; cv=none;
        d=google.com; s=arc-20260327;
        b=qVerzQOjjYnDhA4+WHWlev9zZ9pt4yxp3Kb89cBCTiYQ/4zjeUWOaSBkRTiQdcabsK
         xo74YvtR1TH8/WvLBYy8r+L5V+q+jVR9IJexKQcW4UnSJtX3HeoqSnjRInZoUAukQTjg
         67XLTG0yqx9tM40QKrNcaRtpDzW5W9IdGjGXa7sscaunAIqvQTUfHZuULiS4vAxks4MT
         MI917Z4LOMxMoOZPzLYqnJ8jGCselaQE6NDViHThkwtVtNVJ/gHuBJYdAtZ9LI+qW+/u
         zz1XGB4+EvxdjkMX8J/vyhewnJxWvYXKbtuwfnaD41iqnNJYi+diN6pu3WN3Rc+RJVQ9
         btxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        fh=8i4f5J5nkR82c+t59/I5bY+SAESKsdGB/iWnRXUThKM=;
        b=Ven3/TN0WDPBx17snz7C8lnv0YM/gQfBH/Ssu6ut9SElVi4JQDhIQlwB4yOj5zmh9p
         hJ2uprM3DjZBY1xqztmPfGmaSNr/bijduk+OSTK8k80QU5F+8iZXTRiqt3BCcpJYT70Y
         RUJ7QQo5kZ7SpkMMnIJU/o122MCrMa5VBBM7Psxy68iSBjV5aruLuQibCszqeyIWAJdt
         1B8+NAa/Zo1JRVCiBFomQBsLEZ1e7AbavpYwPZf8WiWXczAl+l6M2zoYd+iQGQKDUiiO
         HAbYeC34ST5n3KlDykTzDC05c3QG4mDvpQPefzJnDVJmwXhkB3QUYBr+au2sRhHgIeRr
         OffQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951231; x=1797556031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=HhAsaZpnKtNmLc72K2eWPH6so4QSx7o9XC0o4GAIwEKS3BVJ5tdNXhfmNzg9hWPAJf
         GFDxlWIxozKKpcV+nNAIfbdfvQ+JX1qTVxgc52+tj6FQA3Mrw6u4NWU7SFylW23UFyRY
         S3Ak+158eUMewKRfATdpRjgdP39fhXuaa5/YrU1pGbGpL2UbOID4Qfk1uVPJbhmJze0Q
         vVwT+4xH94Msg+bepH7LZo1ZJmZedHy51gm2EXnTpM7bVuv7lL64MOA0VMgHGfdt1PzI
         CKjnCWP2OihZM2RlQYdWZXcxXYpp067xqs6L4uX3QQDRk48MBdPzw/fVSw2UvPPSOqkK
         ptlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951231; x=1797556031;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9prSicyuHXJ9GS8IuXkzUyHZ4ANyVDlf5PhW54GFxBA=;
        b=BvyBuIyi59nMNS53znXjBqr6tiqKrktstBELiF8j776i6i4OKppl1NtVYq7FTmwRBT
         0+dmniETb90KukZ8sSqJ3XU20dcZQnk/QZWXIrb2VmIZEaxhq6tEE5ReBz+y6ToeZeRk
         3epByPiLzO3PXWKRyW1oyPndhul/e5DDR4JA2P172x1SjM30LzsxYXp3kCNiPz01YZ7P
         9w9Qgw70ReKjMWNuEWt1P16GJCX+/vM9r68ToDfd2/QQfmyfkc4ZOe1aiTdDwTky0QdD
         Dv9mLgeSc1pldD4h9qLfN2vci3Go72pN4pzhseqKHXNhNMgm19/dEWUzmW/47G7vSilO
         aHPg==
X-Forwarded-Encrypted: i=1; AL+hErGQlXrXifKWslBgNDMElt+cZAn/TKHbBowyGVB4E/3UZCacc045MCnKqBDgl16xNipiNDepm4wm11jPRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqiIWogq0jqozxm0tclEAL5qM+o155MBvnYufd6jDiU/SCLfYp
	n7Fu6LjAGAt8lKWTurj5Qv3ISh0qR1AoGktW+YBd8LM+9TAaLUcmljMFQoUxMhhlGr7sFsG34YN
	+dsgx6iCNd7lqtrEik9X3semr1aM3mI8=
X-Gm-Gg: AZFdTZd14KSMPPdjf4UEh9IEfe9zy/rn2KcGJRnVV8dy2u6XNC0NNO4Iu6VcVfEP72g
	33hmC1okzncEtorvSHTcJEMMmKZyz5esG20i5unNpX3W96sYl/59YTJFiBVs6HODBsJ5f619iV/
	kO6OrMyiglM/UeoxLbVxH5MLINaBHTfknFxKQNQKZ0n5yMBfT142Sx/vXf0LHA1CsSc1y//9L51
	uHjYXZh9lZtK8Ux/dbCVH8qAbZlyuSgWFS5En/lvegqfJ3ZLs9LDZjnRGPH1PPsbngDjMCeH6Na
	+G7jjsS/SZjsu6sKCMXIKNnJHBFGe5ChBX7Vdm9tdLZ8HHQGJedTbdmyCPznaF9hoZlciwbtqkJ
	ZvbKBwqahnFImEyLODbCoIp9wSzcJYQSxEytxag==
X-Received: by 2002:a05:6512:128e:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c5054e5f91mr217533e87.17.1796951230757; Thu, 10 Dec 2026
 17:07:10 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203084635.5694-1-syhuang3@nuvoton.com> <20261203084635.5694-2-syhuang3@nuvoton.com>
 <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
In-Reply-To: <20261210-gifted-cinnamon-cobra-25ba1e@quoll>
From: Sheng-Yuan Huang <hsyemail2@gmail.com>
Date: Fri, 11 Dec 2026 09:06:59 +0800
X-Gm-Features: Aa3M54pKUkbx4OnzCEqge24IB_ZPckNePaOiU7wT_8XJDIJr8TOU7ij2W-dzXTw
Message-ID: <CACW=pY5WmvB7j4H2S=WvYVgPSUaYSX5VgKL5Nws+0p+CpZMoog@mail.gmail.com>
Subject: Re: [PATCH v1 1/2] dt-bindings: hwmon: tmp401: Add Nuvoton NCT7719W
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Sheng-Yuan Huang <syhuang3@nuvoton.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Krzysztof Kozlowski <krzk@kernel.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8810=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=885:29=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> On Thu, Dec 03, 2026 at 04:46:34PM +0800, hsyemail2@gmail.com wrote:
> >  required:
> >    - compatible
> >    - reg
> > @@ -105,3 +118,13 @@ examples:
> >          ti,beta-compensation =3D <0x7>;
> >        };
> >      };
> > +  - |
> > +    i2c {
> > +      #address-cells =3D <1>;
> > +      #size-cells =3D <0>;
> > +
> > +      sensor@4d {
> > +        compatible =3D "nuvoton,nct7719w";
>
> No need for new example. Also, Sashiko comments were not answered so
> dropping from DT patchwork.
>

Sorry for not responding to the Sashiko feedback earlier.

As the driver direction is still under discussion, it has not yet been deci=
ded
whether this chip should be supported by a new driver or added to the
existing tmp401 driver (tmp401.c). Since this decision may affect the DT
binding, I held off on addressing the Sashiko feedback until the driver
direction is clarified.

I understand that I should have responded to the DT review in the
meantime. I will follow up on the feedback once the driver direction is set=
tled.

Thank you for your understanding.

> Best regards,
> Krzysztof
>
