Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021841;
	b=tVNGTAQ/ceGx05Gl7JhfGJMhqTAhpmXbGFE7uCeYJR3zoxaI8h1mOWrQk4nE4r2EOwL9
	 nAaqkgUwoVUNWr7BbqJ7zUptzhLnA73mFwqSoIkJEb9vNzk4F5spBK2otxG/JJKOJYXOK
	 kl9GRmV5BZLP85bcXNFxEXF1QTkj4ribp2WFjJtjaMGnkVOhlJhsvhw0lO11aUMqSwIfO
	 rgtMdw7/M5kuCJxG3ci7jppOkGuztH892qlw445bkNbMCEXncnj6yh6I/uVK0tbJuufLP
	 zSgZz0857ThQGda3qeEJoKwoPH8jyrhYWEqFJJ9LJnnXvIt/UtjynuiYorFcR+JiINw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
	b=SXLb+3zdsXCOX+7/+KAzJgekkSlAVLb464qlNaGxP1sCST+gCE0mYNzL5Gu9511p+UDl
	 QD3YydE26nc0vBraPkxlw5tq8V6vlQZjMGcPleWWeZmnVrASczz0aXSCjVMMPODFe0ikY
	 RLKMzNhkGic3dK7I/EB7GL1EfcIYEICJ1mmWS1oW703Cwcq69u/U1CV43D9TSMi+hFRXg
	 zXzIn7tYqYBY7TeWIYSCOX0E6vY7KZVQNh9P2k8J5QvUFUlC+fmHLZBqIXdXe3TRneBBf
	 sF1uUHtsfvuI7vjul0sWB/y81zbNh36vXGLYP0rZ6BFZkTAvDE+XfEdwlBOqo69hm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXRp9q30;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E35606A68D
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 10:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E35606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXRp9q30
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso877212241.3
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 02:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021840; x=1798626640; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=HXRp9q30VlILLaroibcNBMbvkLz5H8cDwhVN9wET4ZWGKojRegNdHQXbyahK9zl1dL
         RcecxFpVbwM2zAS7uUnyACliLkVPXCqRZA0mW+Jx/BMxwP+II5lmOTD6M7aWuFiSx++r
         CPYooLrUMadMKC2rNY/OGy0kmfeW+D++2/OIOv8JACp8P8VDM55tSoL27YKRhPZNKONs
         VfrLWA4kJy69xNtLQqaOibdoMoswaZasP5oQyaPWMNClzdVLGq00Z2QDxEJvkbS4UCPn
         wVj+ZvVjWO1oLtxHJeF80MgVLkFoVgT9qUgECSyn2kNC9V8BjwSnq40vPGMW519M14w8
         8oJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021840; x=1798626640;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBgf+e3jsjcGcYDOAAWfw9kYNZosopc2ClVMbGNxe2Y=;
        b=w05X4a9SCYx0ytV2/bqZGx6LedEJrCc/QKLzKPT7ink1HXFZDA4GDNPbhNLL3DJxq+
         guWMhNVZEueYsiA8A9kYS5QmuUu0P0qLB9AdBIR4c9BmfwScyH0EhepxvU6dkza5zGkU
         goDIAtV7m00VcmHG/Sc5ioGKmaWtbqWjxIRn4risWsw9c4fWbW7fWg8tKXL01Lfth2H/
         HPcHXiG6bb37YOwfZE3mHSCxHMqONfi/dtj6dAUetCHK97aq5kOY0ATjpm3LgBIK6ZiQ
         dHL6P1Fo5rUwjjA4T3AcN2rY5ngjsnGwtWXdwbXPYFaxBpEYsaBmHZiflukvCi+SUnMt
         jIxg==
X-Forwarded-Encrypted: i=1; AL+hErHl9esAkKC39AaJmnrpkZkuYNYHpFbefffPThX0gstL0ozzUwiwjUc+cHnoYso89uyf3VMN9owyzFbKgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHetCscXJDYAtWyK1ieKGkAJ3JNFMeysd+YmNOnuo3vFzXXiBcW
	rbgT2zNKahQX9SEvgHul1kIYiize0Mzv2bl4kNHq3+Wgbbs6ZDBU3UaqSgBwq2QttRg=
X-Gm-Gg: AZFdTZerXL8FpnXscWd/iAaN3m7aKD2pFW2X4SwufETr9n3ov8Jb/kUqOT2rz9GtxGL
	OixtodWZdYKjx7qN7g9BPVEffxp6fl4Krsdz/UmqWgx1GU3BU5AuQQvV/uvde8CouRoLXXaGPOi
	ssLJ6sgn63TkzQv1PX5r4Wpo2mxIe6B8t1r8fJQ/TKRbrVa7pu4TXzct+Sv5MTDhVJ2bKMKvauC
	DFRLmOB6ps5FlvqJ/Awg3DIOwqRvidr0VEtOirdhXM0zUqtY4TbzcZzgDx5jzRhXg1NRT+KWhBD
	qoIihWp5L254aG7wvb3AP5s+1R/ig5/jwevsJl5rySc9pXZIfL91KsjnI0St8loBeW4pHXqjbY5
	/vZaEjF1fgn3zitnCO6TeDD+d4kIVM7gvO2DwBmWw+8wPyV9ET8ckVcrZXKvgLjIuIJvhbIqVR+
	2xi0TPSs9prVFnCrv6bNeEUvPg3z1uQF2uuUEe61zDo5uzSk3RU7bzKLEeW9klHNDcv0/dwYDhK
	0NXOeHcVCSkR/dUTtnA9xaBwZ2LR6AlI0l2mFioTjk8/OPBhYx56sdDSH3cOvjT3H4yd/wOY1J4
	nEmw8IOnV6wUlJItOPz/9dtnWxZr5IIVxW49CDlAAdH7ZlfoGDmzhfRyIPlrX4GBIHqMiX0ho7A
	hGDbQTi+l6iLa/mTDx/r8wMdsYg5+HLO8DHUX6MR4iC+aLGeaKniN48FYfAtszaaNJ1wjrzy0wJ
	0fTnybG3tl7+E1XJb42+Ej
X-Received: by 2002:a05:6102:1614:b0:7db:341e:8da0 with SMTP id ada2fe7eead31-7ddc0039ee5mr1944866137.22.1798021840152;
        Wed, 23 Dec 2026 02:30:40 -0800 (PST)
Received: from localhost (2a01cb20411d710084ab391666d2f693.ipv6.abo.wanadoo.fr. [2a01:cb20:411d:7100:84ab:3916:66d2:f693])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c9b56sm4089143137.8.2026.12.23.02.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:30:39 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Vegard Hagen <veghag@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 06:30:18 -0400
Message-ID: <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <20261222190603.2223-1-veghag@gmail.com>
References: <20261222190603.2223-1-veghag@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026, Vegard Hagen wrote:
> The driver only uses registers in bank 0, but never selects it.

For comparison, I checked an IT8613E on an Intel N100 system running
Linux 7.4 with the in-tree `it87` driver. The chip probes successfully.
Repeated concurrent reads of `fan2_input` and all three `temp*_type`
attributes succeeded, and the reported sensor types stayed consistent.
I can repeat the same check with v2 once it's posted.

Thanks,
Jerome
