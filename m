Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068121;
	b=1yQQGkyPy8GFxxPMDubPQyKnJ4x0ShmFUPyzQNFJWl+z4MXX4vLHh37HJPQiOL/Ape/+
	 ERR+LxuhPonbmvrRP0pLB3Ts9pkLYs2BT5tu+DmT8E33NjVpq9iBa5kU9p3QucohA2cyT
	 b+6fypIGCHPZ2SC2ZhB5asMXPK4w4lfJpIbNO2H5eTmMQwlW6UBBYL4gKZDthAkzpZOGl
	 679KdVIoewhn4/hfdSprXkMsqNmc5FbdCI1B5e3102ei7AKCeuHwu2Dq3TMFQ8NDFOHKM
	 r12MQqOvidbWT+x5zYXlkfaAZp4Zrb8k4tHRhGWPMyDGNIT+NapaE4TfMLDpAUJX6og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RECygmbcifsUnJiphvi+J0sPRd0/Ub7qd8DeOIaYpNc=;
	b=uLqP+zR9vjbKZoOsJPW0PJOJLj/9uvt5BcbMmlf9KF5kcqrR+9Ndgc4B+FkjJvG40Kkp
	 fZ0js1TBUum7PSkEAsjp/GifCedOf8xrhTrLHvzp9DYcX5et0bkjGKnOpTw69vD75+VFB
	 JWwZQBs8F02UbSsA/mTgx6NxPSFf3xS7WiBRXh3TsR3Lyx3K/4epMavdA90aPxQJOEqS5
	 z/JgYQbm/ago5JsL6jEnl5tu96vwaeY2K6sa/ibvO4C/9/tMo3T68jWxG6Y/Y3sy1pAeW
	 b2f2a29WzAJpY+MciylBMy9CRRlKwFjdGbW8Kle1mz0psZ46aOY+ZycLH4Hm0rsfeCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BssV6Bes;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74D4606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 23:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BssV6Bes
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f5a104417eso19272535ad.0
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 15:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798068120; x=1798672920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RECygmbcifsUnJiphvi+J0sPRd0/Ub7qd8DeOIaYpNc=;
        b=BssV6BesTtLe4gC4Lyt3r9JHnnX+g59jW2Ga8w9Tl0jzTLcA4HJxKiD+QOy03uMJar
         Le8iXcGemCGjrYqe/VQzW1cZ119sLXMAxVFGhgZTav4vuMZgTCL+zqcfqxPVF5GI/vX5
         WNA6ZUh7fATz16V6LhqhSkdwjEz1OK9Gzq3epb0L17N4yHLiwNOsAgtcOzfiWAHreXM+
         oVL1wZDPPPINBCWfU3Bh+/MYomAxe6GycLl69PlZ4rhsPygmmsW3OQ83g4W77u8upBZm
         YjMmoKAYuC7a7J+UxBFWbUWRrFv8yD1PWDMjdOP2MvBkaM7bp1z80zLUy/3SgP1zAKHn
         A5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798068120; x=1798672920;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RECygmbcifsUnJiphvi+J0sPRd0/Ub7qd8DeOIaYpNc=;
        b=1iyY6v1r8+fgc3kAKM0CWoMbpyj0FmNNCfSnlFYmgoh2DSSUqsURneVObH2aCKetlV
         bxZdAj4xIm+Abrhgdo1SZw7uoyhRcHrPvLnjgwvi2PP9ycG6H0pAJgVt+9nlKXnvb56m
         wvTRI51AccMFZBwL8j56AxSXY3Un5uG/LJzq2VCqZxKIwlJXZOZCoWN+qpu3Dj8Inr2I
         Mw2or5/q2avXC83wJ5s6fpQ8Yd60WFDRhbj4B6KV/uHUvVCSc+7tVnD7JtLX7bik4mTF
         FDwcaV4C+hVRF8+2FJ3sBv3als8rkNd/v6liFEJXIiJva45595ysFoV/qxbD1HMw601M
         CR5Q==
X-Forwarded-Encrypted: i=1; AL+hErFbw1GDFZBWXvOh3SeQLBgWCkYVOqdISIBxPd5J8dIaSf1gP6IH4mO0J4pGhJ/4mv6Hb1TemrwLcy4AAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFVo4BeJl5eYix9zwClC0OTu9rhghgbdrXQ7chluVjDDMCu5VJ
	AHcDdXQyDLk43p3jSmxlAtOY9HnTDyiqG5LtYnwZ3+JRLAtkgmsPJ+gBmdH2Rssw
X-Gm-Gg: AZFdTZeqyvaU1Gf7ysfcAPo5D3OPKYmFl8IHmHM9D3pqKbJGY6HvhkzFtQrYwbRkVY0
	wXHYAjsW3Afys/At6rYE3Y/eMqUhaE2asgROYkE/j5CNgHey0TwJqvXS8JOuwI/1Mo+PDVwbx15
	3qd4q5yL1qQBnrQGq6qB8s92jMtGtzvzVY5MOBLnxI4Wqy8SWStEoPUKAS9wOOeTMr5sqyZisRN
	cGGPB7ubpG8782TihqEP5rYde62QH1LGRZ4470zk/Z2TOET/VFP9CS7VU5KookbJG5WMI2vSdKS
	BB20sJOhgQeVcMDVTaTfHbl1gzAaRFjF3MgprEmy2c73Suvhm8v1wjjm689oO+X+elJrM9yAcYU
	+jD1fnvQvoJowC+6f0O+KFJQhsUJ45eAgNfyirZPXoqskVOUgw8PDOvAX32XKLK5We1bcGwhuWb
	7dI8Fxm/1WJosPzJmzLyNk9220tTK0hcgXX1QIPeH6pSgKI49dQWv1Ff0qsd28qacTGmClRyzG2
	yzvC8drDuDft5DNmxq2MAxbvK9E/qyU6v/5ojyh/4BBZsBA52uR+pGjSiro3aBrJ67FRxGi4VfL
	net0f2OjQFFuX1GinI5y6nrBZgJhh8HbvAAPVgTshUdKe0rswFfvC+gd2LVTiWvHOaezhx1sSjG
	q0fIbdFZQsawVhp1W
X-Received: by 2002:a17:903:19c3:b0:2f7:2c04:e546 with SMTP id d9443c01a7336-2f765999278mr56416915ad.16.1798068120037;
        Wed, 23 Dec 2026 15:22:00 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:c31e:bd72:69c5:c218:6f41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm103030205ad.2.2026.12.23.15.21.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:21:59 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	Jia Ston <ston.jia@outlook.com>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Thu, 24 Dec 2026 04:51:41 +0530
Message-ID: <20261223232141.16172-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe>
References: <7ee1925cf39b966316d5703a90533280dceb92ad.camel@rong.moe>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Rong,

I tested your v2 on my LOQ 15IRX10.
The setup and the results are in my reply to its cover letter [1].

Let me 1st tell you guys the current status of the series:

- Fan Table Data in lenovo-wmi-capdata, the live thermal mode
  in lenovo-wmi-gamezone, the new lenovo-wmi-fan driver for
  Fan_Get_Table, and a helper in lenovo-wmi-other that converts
  RPM to PWM currently work and I also tested Vladyslav's v2
  (with the fixes you suggested) of Fan Full Speed and it also works.
  I tested it with the option that ignores Fan Test Data (see patch 4 in [1]).

- the new RPM range and pwmX_auto_pointY_* are still pending. Both
  depend on my questions below.

On Wed, 2026-12-23 at 02:26 +0800, Rong Zhang wrote:
> I think we can take the advantage of fanX_enable by defining the below
> modes:
>
>    0: full speed (Fan Full Speed or Fan Test)
>    1: manual (Fan Test)
>    2: auto (default curve, Fan Method or Fan Test)
>    3: auto (custom curve, Fan Method)

I think you mean pwmX_enable. I'd add 3 together with write support, not
in this series, because it needs Fan_Set_Table. Also, in Vladyslav's
last test [2] the fans didn't follow the stored table after switching
from custom to balanced and back, and my laptop does the same (see
below). So a read-only driver can't know whether 3 would be true.

> Still, we should validate Fan Table instances once collected by
> ignoring unordered instances with a dev_warn().
> [...]

OK. I'd do this in lenovo-wmi-other, like your check of the Fan Test
Data. It runs once at bind, for fans 1-4 in all five modes, before any
fan is hidden. The debugfs file of lenovo-wmi-capdata then still shows
the faulty instance.

I'd ignore an instance if a speed or a temperature is lower than the one
before it. Equal neighbours must stay allowed: all 32 dumps have
instances with equal temperatures, and 14 have some with equal speeds.
With this rule, only fan 3 of NXCN19WW is ignored.

> Given that FAN_TABLE_DATA also describes the same thing, I can think of
> (c):
>
>     fanX_min: min(FAN_TABLE_DATA, FAN_TEST_DATA)
>     fanX_max: max(FAN_TABLE_DATA, FAN_TEST_DATA)

Cool, I wonder why I didn't think of this approach anyway, I think it
needs Fan Table Data in lenovo-wmi-other, so I'd add it as its own
patch in the series, using the speeds of all modes. I found 2
problems in the dumps:(

- 16 of the 32 dumps with Fan Method have no Fan Test Data, but
  Capability Data 00 says that the speed can be set. On a write, the
  firmware does nothing (3 dumps), writes it to the EC field that the
  current speed is read from (7), or writes only the low byte of the
  RPM (6, 3rd point in [1]). So I'd show fanX_min and fanX_max for these
  fans, but no fanX_target and no pwmX.

- On 3 dumps (R3CN44WW, R8CN25WW, T2CN33WW), Fan Table Data starts at
  0 RPM, but Fan Test Data at 1800 or 1900. If writes use the new range
  too, writing 0 to pwmX sends a speed of 0 to the EC. On T2CN33WW these
  are the same bytes as for auto (4th point in [1]). On my LOQ (R3CN44WW),
  the fan then reads 0 RPM, and the EC didn't start it again when the
  CPU got hot. I loaded the driver with relax_fan_constraint=1 and wrote
  1 to both fanX_target, which the firmware sends as a speed of 0. With
  a CPU load, both fans still read 0 RPM after almost 3 minutes, the
  last 89 s of them at 80 to 89 °C. The 0 RPM in Fan Table Data is part
  of a curve that speeds up with the temperature, a manual speed isn't.

I know you'd permit the wider range for writes. But because of the
2nd problem, I'd use the lower minimum only for the scale:

- For pwmX and the auto points, 0-255 will cover (c), so 0-5400 RPM on
  my LOQ.
- fanX_min and the lowest speed for writes will be the minimum of Fan
  Test Data, 1900 on my LOQ. A lower pwmX gives 1900, like 0 does in
  your v2, and a lower fanX_target still gets -EINVAL.
- For fanX_max and the highest speed for writes, (c) again.

If fanX_min showed 0, fanX_target would still refuse 1000, and writing 0
there means auto. The downside is that on these 3 dumps the scale starts
below fanX_min: on my LOQ, pwmX values from 0 to 94 would all give
1900 RPM. I'd document that. Is that OK for you?

> Doing the same on Fan Method also makes sense as long as:
>
> - the firmware keeps the custom fan curve once set, even after switching
> among different gamezone modes
> - some devices don't have the constraint
>
> I will be OK with whatever agreement you three reach about this.

As you agreed after Vladyslav's test, I'll keep -EBUSY for the auto
points. My laptop stops following the curve too (see below). And in
extreme mode, Fan_Get_Table returns a fixed table on 25 of the 32 dumps,
not the stored one.

Ston and Vladyslav, is this OK for you too?

> > 1. Does a fan speed set through LENOVO_OTHER_METHOD (fanX_target, pwmX)
> >    override the custom curve? Does it survive a mode change?
>
> Doesn't your device (LOQ 15IRX10, R3CN44WW) support Fan Method + Fan Test
> according to the web page? Could you test it?

Yes to both questions, it does. For this test I called Fan_Set_Table from
a local test module. The CPU was at about 50 C.

- fanX_target overrides the custom curve, also with a lower speed. With
  a curve that gave 3000 and 3300 RPM, writing 2200 brought both fans to
  2200. Writing 0 brought the curve back.
- fanX_target survives a mode change. I set 3000 and switched from
  custom to balanced and back, and from balanced to custom. (Before this
  test, I hadn't set a curve.)

The curve itself doesn't survive a mode change, and the fans didn't
follow it before my first Fan_Set_Table call:

- At first, Fan_Get_Table returned the levels 1, 2, 3, 4, 5, 6, 7, 8, 8,
  8, but both fans ran at 2200 RPM in custom mode. That speed isn't in
  Fan Table Data of my laptop, for any fan or mode.
- After I set exactly these levels with Fan_Set_Table, the fans went to
  1100 and 1400 RPM, which is level 2 of their tables. With level 7 they
  went to 3000 and 3300, with level 6 to 2400 and 2700.
- With level 7 set again, I switched to balanced. The fans went to 1100
  and 1400 RPM and stayed there for 45 s after switching back to custom,
  although Fan_Get_Table still returned level 7. Vladyslav saw the same
  on LZCN45WW [2]. After writing 0 to fanX_target, they ran at 2200
  again. After setting the same levels again, they went back to 3000 and
  3300.

I also have to add something to my last mail. I wrote that Fan_Set_Table
writes the speeds of fan 1 for all three sensors. The AML does that, but
fan 2 didn't run at them here. It settled at the speeds of its own table
for levels 2, 6 and 7. (At these levels, that is also fan 1 + 300 RPM.)
So I'd keep showing each fan's own speeds.

So pwmX_auto_pointY_* would show the curve that is stored, even if the
fans don't follow it, and a read-only driver can't see the difference.
I'd say so in the documentation. Is that a good idea?

> If we want to map all sensors to pwmX_auto_pointY_temp, we may take the
> advantage of pwmX_auto_channels_temp, which is a bitmap:
> [...]

Hmm, I prefer leaving this out for now. Fan_Get_Table returns no temperatures
on any of the 32 dumps. SensorTable is a copy of the levels on 11 of them, and
all zeros on 21.

In your mail to Vladyslav you also asked which sensors each model
prefers. These are the sensors in Fan Table Data, the same in all modes:

  fan 1   fan 2   fan 3   fan 4   dumps
  1, 4    5       -       -       29
  1       5       -       4        3 (Q7CN, RECN20WW, SMCN19WW)
  1, 4    5       5       -        1 (NXCN19WW)
  1, 4    1       -       -        1 (UACN23WW)

RECN20WW and UACN23WW are counted twice, as the sensors differ between
their tables.

I can't see which sensor the EC prefers. On 11 dumps, Fan_Set_Table
writes the temperatures of all three rows (sensors 4, 5 and 1) to the
EC. They match Fan Table Data, except for:

- M1CN37WW: all three sensors
- some variants of LZCN32WW and LYCN50WW: sensors 5 and 1, with the
  values that Vladyslav found on LZCN45WW

On the other 21 dumps it writes only the levels.

And in your answer to Vladyslav's test, you asked how many models have
level 0 defined. All 32 dumps store it without a check. On 11 of them,
the AML looks up the speed, and for level 0 it reads the length of the
row (10) instead. This gives 0 RPM on 10 dumps and 10 RPM on T2CN33WW.
On the other 21, the EC does the lookup, so I can't see it. A test on my
laptop wouldn't tell, because level 1 is 0 RPM in its custom rows too.
I'd support only levels 1-10, as you said.

[1] https://lore.kernel.org/all/20261223231824.15580-1-punnaysharma805@gmail.com/
[2] https://lore.kernel.org/all/20261222195421.637346-1-karpenkovladyslav227@gmail.com/

Thanks,
Punnay
